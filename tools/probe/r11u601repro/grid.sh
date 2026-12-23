#!/usr/bin/env bash
# grid.sh <workdir> <case dir>...   — every unsized fill of each case, golden
# against the pristine binary (BASE) and the pass binary (NEW).
# Env: BASE, NEW (slang-uhdm binaries). Prints per case: the verdict of NEW
# (uhdm-cmp | strict) and the fill constants (loc | decompile | size | value |
# typespec) of golden (G), BASE (B) and NEW (N) with their multiplicity.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
W=$1; shift
: "${BASE:?set BASE}" "${NEW:?set NEW}"
for c in "$@"; do
  n=$(echo "$c" | tr / _)
  for side in B N; do
    bin=$BASE; [ $side = N ] && bin=$NEW
    d=$W/$n.$side; rm -rf "$d"; mkdir -p "$d"
    WORK=$d SLANG_UHDM=$bin "$ROOT/scripts/converge.sh" "$c/dut.sv" > "$d/out" 2>&1
    "$ROOT/build/uhdm-strictcmp" "$d/slpp_all/surelog.uhdm" "$d/slang.uhdm" 2>&1 | tail -n 1 > "$d/strict"
  done
  L=$(grep -n "= *'[01xzXZ]" "$c/dut.sv" | grep -v "^[0-9]*: *//" | cut -d: -f1 | tr '\n' ' ')
  echo "== $c  NEW: $(grep -oE 'PASS_CMP|CMP_FAIL' "$W/$n.N/out" | head -1) | $(cat "$W/$n.N/strict")   BASE: $(grep -oE 'PASS_CMP|CMP_FAIL' "$W/$n.B/out" | head -1) | $(cat "$W/$n.B/strict")"
  for l in $L; do
    echo " G: $(python3 "$ROOT/tools/probe/r11u601repro/consts.py" "$W/$n.N/surelog.dump" "$l" | grep "'[01]\|BIN" | sort | uniq -c | tr '\n' ' ')"
    echo " B: $(python3 "$ROOT/tools/probe/r11u601repro/consts.py" "$W/$n.B/slang.dump" "$l" | grep "'[01]\|BIN" | sort | uniq -c | tr '\n' ' ')"
    echo " N: $(python3 "$ROOT/tools/probe/r11u601repro/consts.py" "$W/$n.N/slang.dump" "$l" | grep "'[01]\|BIN" | sort | uniq -c | tr '\n' ' ')"
  done
done
