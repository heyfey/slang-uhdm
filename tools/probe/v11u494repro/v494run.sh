#!/usr/bin/env bash
# v494run.sh <case_dir> <outroot> : golden once, pristine + patched, cmp/strict/flag diff
set -u
export SURELOG=${SURELOG:?}
export UHDM_CMP=${UHDM_CMP:?}
export UHDM_DUMP=${UHDM_DUMP:?}
SP=$(dirname "$(realpath "$0")")
PRI=${PRI:?pristine slang-uhdm}
PAT=${PAT:?patched slang-uhdm}
SC=${SC:?uhdm-strictcmp}
c=$1; out=$2/$(basename $(dirname $c))_$(basename $c); mkdir -p $out; cd $out || exit 9
[ -f slpp_all/surelog.uhdm ] || $SURELOG -parse -nobuiltin -nocache $c/dut.sv > surelog.log 2>&1
[ -f slpp_all/surelog.uhdm ] || { echo "$(basename $c) SURELOG_FAIL"; exit 0; }
$UHDM_DUMP slpp_all/surelog.uhdm 2>/dev/null | sed 1d > g.dump
res="$(basename $c)"
for b in pri pat; do
  bin=$PRI; [ $b = pat ] && bin=$PAT
  $bin $c/dut.sv --nobuiltin -o $b.uhdm > $b.log 2>&1; rc=$?
  [ -f $b.uhdm ] || { res="$res $b=SLANGFAIL($rc)"; continue; }
  $UHDM_DUMP $b.uhdm 2>/dev/null | sed 1d > $b.dump
  if $UHDM_CMP slpp_all/surelog.uhdm $b.uhdm > $b.cmp 2>&1; then
    if $SC slpp_all/surelog.uhdm $b.uhdm > $b.strict 2>&1; then st=EQUAL; else st=STRICT_NE; fi
  else st=NOT_EQUAL; fi
  nd=$(python3 $SP/autoflags.py g.dump $b.dump | tee $b.flags | wc -l)
  hd=$(python3 $SP/v494head.py $b.cmp)
  res="$res $b=$st/ad=$nd/$hd"
done
echo "$res"
