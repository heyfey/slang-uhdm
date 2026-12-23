#!/usr/bin/env bash
# gridv.sh BIN OUTDIR MODE CASEDIR... : golden (Surelog, cached per case text + mode) vs BIN.
# MODE: def | elab | synth | formal.  Env: SURELOG UHDM_CMP UHDM_DUMP STRICT_CMP; RUNDIR (same for both binaries).
BIN=$1; OUT=$2; MODE=$3; shift 3
case $MODE in def) SL=""; SU="";; elab) SL="-elabuhdm"; SU="--elabuhdm";; synth) SL="-synth"; SU="--synth";;
  formal) SL="-synth -formal"; SU="--synth --formal";; esac
GC=${GC:-/tmp/v508gcache}; mkdir -p $GC $OUT
for c in "$@"; do
  n=$(basename $c); w=$OUT/$n; rm -rf $w; mkdir -p $w
  key=$(cat $c/dut.sv <(echo $MODE) | md5sum | cut -c1-16)
  r=${RUNDIR:-/tmp/v508g}/$MODE/$n; mkdir -p $r; cp $c/dut.sv $r/
  if [ ! -f $GC/$key.uhdm ]; then
    (cd $r && rm -rf slpp_all && "$SURELOG" -parse -nobuiltin -nocache -sv $SL dut.sv -mt 0 -mp 0 >sl.log 2>&1; [ -f slpp_all/surelog.uhdm ] && cp slpp_all/surelog.uhdm $GC/$key.uhdm)
  fi
  [ -f $GC/$key.uhdm ] || { echo "$n SURELOG_FAIL"; continue; }
  rm -f $r/ours.uhdm
  (cd $r && timeout 300 "$BIN" dut.sv --single-unit --nobuiltin $SU -o $r/ours.uhdm >$w/ours.log 2>&1); rc=$?
  [ -f $r/ours.uhdm ] || { echo "$n SLANG_FAIL rc=$rc"; continue; }
  cp $r/ours.uhdm $w/ours.uhdm; md5sum < $r/ours.uhdm | cut -c1-32 > $w/md5
  if "$UHDM_CMP" $GC/$key.uhdm $w/ours.uhdm > $w/cmp.log 2>&1; then
    if "$STRICT_CMP" --max 0 $GC/$key.uhdm $w/ours.uhdm > $w/strict.log 2>&1; then v=EQUAL; else v="STRICT_NOTEQUAL $(head -c 120 $w/strict.log | tr '\n' ' ')"; fi
  else
    v="NOT_EQUAL $(awk '/^LHS:/{l=1;next} l&&/^(decompile:|)$/{next} l&&n<3{printf "%s | ",$0;n++} /^RHS:/{print; exit}' $w/cmp.log | cut -c1-220)"
  fi
  [ -f $GC/$key.dump ] || "$UHDM_DUMP" $GC/$key.uhdm 2>/dev/null | sed 1d > $GC/$key.dump
  "$UHDM_DUMP" $w/ours.uhdm 2>/dev/null | sed 1d > $w/ours.dump
  diff $GC/$key.dump $w/ours.dump > $w/dump.diff
  echo "$n $v dd=$(grep -c '^[<>]' $w/dump.diff) md5=$(cat $w/md5)"
done
