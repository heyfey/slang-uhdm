#!/usr/bin/env bash
# grid.sh <binary> <workdir> <case dir>...  [env passes through, e.g. R11U585_OFF=1]
# Per case: Surelog v1.92 golden vs <binary> through scripts/converge.sh, then
# the strict comparator.  Prints: case, uhdm-cmp verdict, strict verdict, and
# the first line of cmp.log's divergence (LHS = golden).
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
BIN=$1; WD=$2; shift 2
for c in "$@"; do
    n=$(basename "$(dirname "$c")")_$(basename "$c")
    w=$WD/$n
    r=$(SLANG_UHDM=$BIN WORK=$w "$ROOT/scripts/converge.sh" "$c/dut.sv" | grep -oE 'PASS_CMP|CMP_FAIL|SURELOG_FAIL|SLANG_FAIL' | head -n1)
    st=-
    if [ -f "$w/slpp_all/surelog.uhdm" ] && [ -f "$w/slang.uhdm" ]; then
        st=$("$ROOT/build/uhdm-strictcmp" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" | tail -n1 | cut -c1-60)
    fi
    echo "$n $r $st"
done
