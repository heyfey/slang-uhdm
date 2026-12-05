#!/usr/bin/env bash
# grid.sh <binary> <workdir> <case dir>...  [env passes through, e.g. R11U577_OFF=1]
# Per case: Surelog v1.92 golden vs <binary> through scripts/converge.sh, then
# the strict comparator.  Prints one line per case: case, uhdm-cmp verdict,
# strict verdict, and keeps <workdir>/<case>/strict.txt (every strict difference).
# A case whose golden exists already in <workdir>/<case> with the same source
# reuses it (GRID_REUSE=1).
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
BIN=$1; WD=$2; shift 2
for c in "$@"; do
    n=$(basename "$c")
    w=$WD/$n
    r=$(SLANG_UHDM=$BIN WORK=$w "$ROOT/scripts/converge.sh" "$c/dut.sv" | grep -oE 'PASS_CMP|CMP_FAIL|SURELOG_FAIL|SLANG_FAIL' | head -n1)
    st=-
    if [ -f "$w/slpp_all/surelog.uhdm" ] && [ -f "$w/slang.uhdm" ]; then
        "$ROOT/build/uhdm-strictcmp" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" > "$w/strict.txt" 2>&1
        st=$(tail -n1 "$w/strict.txt")
    fi
    echo "$n $r $st"
done
