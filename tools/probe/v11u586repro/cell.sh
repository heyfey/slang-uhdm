#!/bin/bash
# cell.sh <case dir> <outdir>: golden (Surelog) once, then the pristine binary
# ($PRISTINE) and the patched binary ($PATCHED); prints both verdicts
# (EQUAL / STRICT_NE / NOT_EQUAL) and whether the two databases differ.
# Run from the repository root; Surelog and the UHDM tools come from
# third_party, the strict comparator from build/.
C=$(realpath "$1"); O=$2
WT=$(pwd)
UB=$WT/third_party/Surelog/build/third_party/UHDM/bin
mkdir -p "$O"; cd "$O" || exit 9
[ -f slpp_all/surelog.uhdm ] || "$WT/third_party/Surelog/build/bin/surelog" -parse -nobuiltin -nocache "$C/dut.sv" > surelog.log 2>&1
[ -f slpp_all/surelog.uhdm ] || { echo SURELOG_FAIL; exit; }
"$UB/uhdm-dump" slpp_all/surelog.uhdm 2>/dev/null | sed '1d' > g.dump
out=""
for t in P N; do
  B=$PRISTINE; [ $t = N ] && B=$PATCHED
  "$B" "$C/dut.sv" --nobuiltin -o $t.uhdm > $t.log 2>&1
  [ -f $t.uhdm ] || { out="$out $t=NORUN"; continue; }
  "$UB/uhdm-dump" $t.uhdm 2>/dev/null | sed '1d' > $t.dump
  if "$UB/uhdm-cmp" slpp_all/surelog.uhdm $t.uhdm > $t.cmp 2>&1; then
    if "$WT/build/uhdm-strictcmp" slpp_all/surelog.uhdm $t.uhdm 2>&1 | tail -n 1 | grep -q STRICT_EQUAL; then v=EQUAL; else v=STRICT_NE; fi
  else v=NOT_EQUAL; fi
  out="$out $t=$v"
done
cmp -s P.dump N.dump && echo "$out same" || echo "$out CHG"
