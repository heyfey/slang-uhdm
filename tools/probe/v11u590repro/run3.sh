#!/usr/bin/env bash
# run3.sh <outdir> <case dir>...: golden once per case (re-run when the source changes),
# verdicts, and def-view stmts for G / P(pristine) / N(new)
set -u
WT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
SL=$WT/third_party/Surelog/build/bin/surelog
UB=$WT/third_party/Surelog/build/third_party/UHDM/bin
PRI=${PRI:?pristine binary}
NEW=${NEW:?patched binary}
O=$1; shift
for c in "$@"; do
  c=${c%/}; n=$(echo "$c" | sed 's#.*/cases/##; s#/#_#g')
  d=$O/$n; mkdir -p "$d"; src=$(realpath "$c/dut.sv")
  if ! cmp -s "$src" $d/src.sv; then rm -rf $d/slpp_all; cp "$src" $d/src.sv; (cd $d && $SL -parse -nobuiltin -nocache "$src" > sl.log 2>&1); fi
  rm -f $d/P.uhdm $d/N.uhdm
  [ -f $d/slpp_all/surelog.uhdm ] || { echo "SURELOG_FAIL $n"; continue; }
  [ -s $d/g.dump ] || $UB/uhdm-dump $d/slpp_all/surelog.uhdm 2>/dev/null | sed 1d > $d/g.dump
  [ "${GONLY:-0}" = 1 ] && continue
  for k in P N; do
    b=$PRI; [ $k = N ] && b=$NEW
    (cd $d && $b "$src" --nobuiltin -o $k.uhdm > $k.log 2>&1); rc=$?
    if [ ! -f $d/$k.uhdm ]; then eval v$k=SLFAIL$rc; continue; fi
    $UB/uhdm-dump $d/$k.uhdm 2>/dev/null | sed 1d > $d/$k.dump
    if $UB/uhdm-cmp $d/slpp_all/surelog.uhdm $d/$k.uhdm > $d/$k.cmp 2>&1; then
      if $WT/build/uhdm-strictcmp $d/slpp_all/surelog.uhdm $d/$k.uhdm 2>&1 | grep -q '^STRICT_EQUAL'; then eval v$k=EQ; else eval v$k=SNE; fi
    else eval v$k=CMPF; fi
  done
  [ "${GONLY:-0}" = 1 ] && continue
  ds=$WT/tools/probe/r11u590repro/defstmts.py; db=$WT/tools/probe/r11u590repro/defblocks.py
  bp=$(python3 $db $d/g.dump $d/P.dump 2>/dev/null | cut -c1-4); bn=$(python3 $db $d/g.dump $d/N.dump 2>/dev/null| cut -c1-4)
  printf '%-22s %s->%s def:%s->%s\n   G[%s]\n   P[%s]\n   N[%s]\n' "$n" "$vP" "$vN" "$bp" "$bn" "$(python3 $ds $d/g.dump)" "$(python3 $ds $d/P.dump 2>/dev/null)" "$(python3 $ds $d/N.dump 2>/dev/null)"
done
