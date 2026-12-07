#!/usr/bin/env bash
# grid.sh <binary> <workdir> [case dir ...]
# Runs every case (default: every cases/*/*/dut.sv of this pass) through
# scripts/converge.sh with <binary> as slang-uhdm, then the strict comparator
# (golden first), and prints one line per case:
#   <case> <uhdm-cmp verdict> <strict verdict and first differing record>
# The repository's build/uhdm-strictcmp is used unless STRICTCMP is set.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
BIN=$(realpath "$1"); WD=$2; shift 2
STRICT=${STRICTCMP:-$ROOT/build/uhdm-strictcmp}
HERE=$(dirname "$(realpath "$0")")
if [ $# -eq 0 ]; then set -- $(cd "$HERE" && ls -d cases/*/*/ | sed 's#/$##'); fi
mkdir -p "$WD"
for c in "$@"; do
    src=$HERE/$c/dut.sv
    [ -f "$src" ] || src=$ROOT/$c/dut.sv
    w=$WD/$(echo "$c" | tr '/' '_')
    rm -rf "$w"
    v=$(SLANG_UHDM=$BIN WORK=$w "$ROOT/scripts/converge.sh" "$src" 2>&1 | grep -oE 'PASS_CMP|CMP_FAIL|SURELOG_FAIL|SLANG_FAIL' | head -n 1)
    st="-"
    if [ -f "$w/slpp_all/surelog.uhdm" ] && [ -f "$w/slang.uhdm" ]; then
        st=$("$STRICT" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" 2>/dev/null | head -n 3 | tr '\t\n' '  ' | tr -s ' ')
    fi
    echo "$c $v $st"
done
