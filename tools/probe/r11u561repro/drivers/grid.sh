#!/usr/bin/env bash
# grid.sh <out-dir> <case-dir>...  — run each case through scripts/converge.sh
# with $SLANG_UHDM and judge it with uhdm-cmp and uhdm-strictcmp.
# Prints one line per case: <case> <cmp verdict> <strict verdict> <dump diff lines>.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../../.." && pwd)
OUT=$1; shift
for c in "$@"; do
    n=$(basename "$c")
    W=$OUT/$n
    rm -rf "$W"
    r=$(WORK=$W "$ROOT/scripts/converge.sh" "$c/dut.sv" 2>&1)
    cmp=$(echo "$r" | grep -oE 'PASS_CMP|CMP_FAIL|SURELOG_FAIL|SLANG_FAIL|SLANG_NO_UHDM' | head -n 1)
    st=$("$ROOT/build/uhdm-strictcmp" "$W/slpp_all/surelog.uhdm" "$W/slang.uhdm" 2>/dev/null | tail -n 1 | awk '{print $1}')
    dd=$(grep -c '^[-+][^-+]' "$W/dump.diff" 2>/dev/null)
    echo "$n $cmp ${st:-?} dd=$dd"
done
