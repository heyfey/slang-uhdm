#!/bin/bash
# grid.sh <casedir-root> <workdir> [binary]
# Runs scripts/converge.sh on every <casedir-root>/**/dut.sv (Surelog golden
# and slang-uhdm on the same source), then the strict comparator, and prints
# one verdict line per case: DUMP_MATCH/DUMP_DIFF, PASS_CMP/CMP_FAIL, the
# strict verdict.  The binary defaults to $SLANG_UHDM, else build/slang-uhdm.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
CASES=$(realpath "$1")
WORKROOT=$2
BIN=${3:-${SLANG_UHDM:-$ROOT/build/slang-uhdm}}
mkdir -p "$WORKROOT"
for d in $(find "$CASES" -name dut.sv -printf '%h\n' | sort); do
    rel=${d#$CASES/}
    w=$WORKROOT/$(echo "$rel" | tr / _)
    rm -rf "$w"
    r=$(cd "$ROOT" && SLANG_UHDM=$BIN WORK=$w scripts/converge.sh "$d/dut.sv" 2>&1 |
        grep -E 'DUMP|CMP|FAIL' | sed 's/ (.*)//' | tr '\n' ' ')
    s=$("$ROOT/build/uhdm-strictcmp" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" 2>/dev/null | tail -n 1)
    echo "$rel $r| $s"
done
