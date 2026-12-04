#!/bin/bash
# usage: grid.sh <out.tsv> <casedir>...
# env: ROOT (the checkout; default: this script's checkout), WR (work root, required),
#      BINS="name=path ..." (slang-uhdm binaries), ENVX="VAR=1 ..." (optional),
#      SLX / SUX: extra Surelog / slang-uhdm flags (the config grid: SLX="-cfg cfg -elabuhdm"
#      SUX="--cfg cfg --elabuhdm", the testflags translation; give it its own WR).
# Runs Surelog (the probe stage's flags) and each binary (the probe stage's flags)
# on each case's dut.sv in $WR/<group>_<case>/ and prints, per binary, the exit
# code, the uhdm-cmp head length (0 = equal), the strict comparator's last line
# and the size of the dump diff (golden = LHS).
ROOT=${ROOT:-$(cd "$(dirname "$(realpath "$0")")/../../../.." && pwd)}
SURELOG=$ROOT/third_party/Surelog/build/bin/surelog
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
UHDM_CMP=$UB/uhdm-cmp; UHDM_DUMP=$UB/uhdm-dump
SC=${SC:-$ROOT/build/uhdm-strictcmp}
for t in "$SURELOG" "$UHDM_CMP" "$SC" "$UHDM_DUMP"; do [ -x "$t" ] || { echo "missing $t"; exit 2; }; done
[ -n "$WR" ] || { echo "WR not set"; exit 2; }
out=$1; shift; : > $out
for c in "$@"; do
  c=$(readlink -f $c); key="$(basename $(dirname $c))/$(basename $c)"
  d=$WR/$(echo $key | tr / _); mkdir -p $d
  if ! cmp -s $c/dut.sv $d/dut.sv; then rm -rf $d/golden $d/golden.rc $d/gdump.txt; cp $c/dut.sv $d/dut.sv; fi
  if [ ! -s $d/golden/slpp_all/surelog.uhdm ]; then
    rm -rf $d/golden $d/gdump.txt
    (cd $d && timeout 300 $SURELOG -parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0 $SLX -o golden >/dev/null 2>&1 </dev/null); echo $? > $d/golden.rc
  fi
  line="$key	slrc=$(cat $d/golden.rc)"
  for nb in $BINS; do
    n=${nb%%=*}; b=${nb#*=}; [ -x "$b" ] || { echo "missing $b"; exit 2; }
    rm -f $d/out_$n.uhdm
    (cd $d && timeout 300 env $ENVX $b dut.sv --single-unit --nobuiltin $SUX -o out_$n.uhdm >/dev/null 2>$d/err_$n.txt </dev/null); rc=$?
    if [ -s $d/golden/slpp_all/surelog.uhdm ] && [ -s $d/out_$n.uhdm ]; then
      $UHDM_CMP $d/golden/slpp_all/surelog.uhdm $d/out_$n.uhdm > $d/cmp_$n.txt 2>&1
      cc=$(wc -l < $d/cmp_$n.txt)
      s=$($SC $d/golden/slpp_all/surelog.uhdm $d/out_$n.uhdm 2>&1 | tail -1)
      [ -s $d/gdump.txt ] || $UHDM_DUMP $d/golden/slpp_all/surelog.uhdm 2>/dev/null | sed 1d | sed "s#$d/##g; s#, id:[0-9]*##g" > $d/gdump.txt
      $UHDM_DUMP $d/out_$n.uhdm 2>/dev/null | sed 1d | sed "s#$d/##g; s#, id:[0-9]*##g" > $d/dump_$n.txt
      dd=$(diff $d/gdump.txt $d/dump_$n.txt | grep -c '^[<>]')
    else cc=NA; s=NA; dd=NA; fi
    line="$line	$n:rc=$rc cmp=$cc dist=$dd [$s]"
  done
  echo "$line" | tee -a $out
done
