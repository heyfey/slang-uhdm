#!/usr/bin/env bash
# grid.sh <binary> <outdir> [case-dir ...]
# Runs every case (default: the cases/ tree next to this script) through
# scripts/converge.sh with SLANG_UHDM=<binary> and the strict comparator.
# One line per case: <case> <uhdm-cmp verdict> <strict verdict> <first lhsPath>.
# Direction: LHS = Surelog's golden, RHS = ours.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../../../.." && pwd)
BIN=$(realpath "$1"); OUT=$2; shift 2
mkdir -p "$OUT"
if [ $# -eq 0 ]; then set -- $(find "$HERE/../cases" -name dut.sv -printf '%h\n' | sort); fi
for c in "$@"; do
    c=$(realpath "$c")
    n=$(echo "$c" | sed -E 's#.*/(cases|probe)/##; s#/#_#g')
    w=$OUT/$n
    rm -rf "$w"; mkdir -p "$w"
    r=$(WORK=$w SLANG_UHDM=$BIN "$ROOT/scripts/converge.sh" "$c/dut.sv" 2>&1 | grep -oE 'PASS_CMP|CMP_FAIL|SURELOG_FAIL|SLANG_FAIL|SLANG_NO_UHDM' | head -1)
    st=-
    if [ -f "$w/slpp_all/surelog.uhdm" ] && [ -f "$w/slang.uhdm" ]; then
        "$ROOT/build/uhdm-strictcmp" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" > "$w/strict.log" 2>&1
        st=$(tail -n 1 "$w/strict.log" | awk '{print $1}')
    fi
    h=$(grep -m1 lhsPath "$w/cmp.log" 2>/dev/null | sed 's/^lhsPath: //')
    [ -z "$h" ] && h=$(grep -m1 lhsPath "$w/strict.log" 2>/dev/null | sed 's/^lhsPath: //')
    printf '%s %s %s %s\n' "$n" "$r" "$st" "$h"
done
