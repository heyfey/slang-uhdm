#!/usr/bin/env bash
# grid.sh <outdir> <case-dir>... — run every case (a directory holding dut.sv)
# through scripts/converge.sh with $SLANG_UHDM (default build/slang-uhdm) and
# print one verdict line per case: EQUAL | STRICT_NOTEQUAL | CMP_FAIL, then the
# first differing dump lines (LHS `-` golden = Surelog, RHS `+` = ours).
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
OUT=$1; shift
mkdir -p "$OUT"
STRICT=${STRICT:-$ROOT/build/uhdm-strictcmp}
for c in "$@"; do
    c=${c%/}
    n=$(basename "$c")
    w=$OUT/$n
    rm -rf "$w"
    WORK=$w "$ROOT/scripts/converge.sh" "$c/dut.sv" >"$w.res" 2>&1
    if grep -q PASS_CMP "$w.res"; then
        if "$STRICT" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" 2>&1 | tail -n 1 | grep -q STRICT_EQUAL; then
            v=EQUAL
        else
            v=STRICT_NOTEQUAL
        fi
    elif grep -q CMP_FAIL "$w.res"; then
        v=CMP_FAIL
    else
        v="ERROR($(head -n 1 "$w.res"))"
    fi
    echo "$v $c"
    if [ "${QUIET:-0}" = 0 ] && [ -f "$w/dump.diff" ]; then
        grep -v '^@@\|^---\|^+++' "$w/dump.diff" | grep '^[-+]' | head -n "${LINES_PER:-6}" | sed 's/^/    /'
    fi
done
