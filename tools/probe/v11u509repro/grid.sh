#!/usr/bin/env bash
# Env: SURELOG UHDM_CMP UHDM_DUMP (STRICT_CMP optional). Both producers run in ${RUNDIR}/<case> so file fields agree.
# TOP=<name> passes --top-module/--top to both producers (part of the golden cache key).
# grid.sh BIN OUTDIR CASEDIR... : golden (Surelog, cached per case text) vs BIN; prints case verdict head
BIN=$1; OUT=$2; shift 2
GC=${GC:-${S:?scratch dir}/gc}; mkdir -p $GC $OUT
for c in "$@"; do
  n=$(basename $c); w=$OUT/$n; rm -rf $w; mkdir -p $w; cp $c/dut.sv $w/
  key=$( (cat $c/dut.sv; echo "TOP=${TOP:-}") | md5sum | cut -c1-16)
  ST=; OT=; [ -n "${TOP:-}" ] && { ST="--top-module $TOP"; OT="--top $TOP"; }
  mkdir -p ${RUNDIR:-${S:?scratch dir}/rund}/$n; cp $c/dut.sv ${RUNDIR:-${S:?scratch dir}/rund}/$n/
  if [ ! -f $GC/$key.uhdm ]; then
    (cd ${RUNDIR:-${S:?scratch dir}/rund}/$n && rm -rf slpp_all && "$SURELOG" -parse -nobuiltin -nocache -sv $ST dut.sv -mt 0 -mp 0 >sl.log 2>&1; [ -f slpp_all/surelog.uhdm ] && cp slpp_all/surelog.uhdm $GC/$key.uhdm)
  fi
  [ -f $GC/$key.uhdm ] || { echo "$n SURELOG_FAIL"; continue; }
  cp $GC/$key.uhdm $w/golden.uhdm
  (cd ${RUNDIR:-${S:?scratch dir}/rund}/$n && "$BIN" dut.sv --single-unit --nobuiltin $OT -o $w/ours.uhdm >$w/ours.log 2>&1) || { echo "$n SLANG_FAIL"; continue; }
  "$UHDM_DUMP" $w/golden.uhdm 2>/dev/null | sed 1d > $w/golden.dump
  "$UHDM_DUMP" $w/ours.uhdm 2>/dev/null | sed 1d > $w/ours.dump
  if "$UHDM_CMP" $w/golden.uhdm $w/ours.uhdm > $w/cmp.log 2>&1; then
    v=CMP_EQUAL
    if [ -x "${STRICT_CMP:-}" ]; then
      if "$STRICT_CMP" $w/golden.uhdm $w/ours.uhdm > $w/strict.log 2>&1; then v=EQUAL; else v="STRICT_NOTEQUAL $(grep -m1 -i 'first\|differ' $w/strict.log | cut -c1-80)"; fi
    fi
  else
    v="NOT_EQUAL $(grep -m2 -E 'LHS|RHS' $w/cmp.log | tr '\n' ' ' | cut -c1-160)"
  fi
  diff $w/golden.dump $w/ours.dump > $w/dump.diff; echo "$n $v dd=$(grep -c '^[<>]' $w/dump.diff)"
done
