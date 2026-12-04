#!/usr/bin/env bash
# grid.sh <out-dir> <case-dir>...  — runs scripts/converge.sh on every
# <case-dir>/dut.sv with $SLANG_UHDM and prints one verdict line per case
# (dump verdict, uhdm-cmp verdict, strict verdict).
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
OUT=$(realpath -m "$1")
shift
STRICT=${STRICTCMP:-$ROOT/build/uhdm-strictcmp}
for c in "$@"; do
    n=$(basename "$c")
    w=$OUT/$n
    rm -rf "$w"; mkdir -p "$w"
    r=$(WORK=$w "$ROOT/scripts/converge.sh" "$c/dut.sv" 2>&1 | grep -E 'DUMP_|CMP|FAIL' | awk '{print $1}' | tr '\n' ' ')
    st=-
    if [ -f "$w/slang.uhdm" ] && [ -f "$w/slpp_all/surelog.uhdm" ]; then
        st=$("$STRICT" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" 2>/dev/null | tail -n 1 | awk '{print $1}')
    fi
    printf '%-28s %s %s\n' "$n" "$r" "$st"
done
