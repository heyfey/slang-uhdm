#!/usr/bin/env bash
# grid.sh OUTDIR [CASE_DIR...] -- run every grid cell of pass 593 through
# scripts/converge.sh with $SLANG_UHDM and print one verdict line per cell:
#   <case dir> PASS_CMP|CMP_FAIL|... [STRICT_EQUAL|STRICT_NOTEQUAL ...]
# With no CASE_DIR, the cells are every dut.sv under tests/probe/r11u593repro
# and tools/probe/r11u593repro.  OUTDIR receives one converge work directory
# per cell (surelog.dump, slang.dump, dump.diff, cmp.log).
# Direction in every diff: LHS / `-` / golden = Surelog; RHS / `+` = ours.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
OUT=${1:?usage: grid.sh OUTDIR [CASE_DIR...]}
shift
mkdir -p "$OUT"
cd "$ROOT" || exit 9
if [ $# -eq 0 ]; then
    set -- $(find tests/probe/r11u593repro tools/probe/r11u593repro -name dut.sv \
                 -printf '%h\n' | sort)
fi
STRICT=${STRICT_CMP:-$ROOT/build/uhdm-strictcmp}
for c in "$@"; do
    w=$OUT/$(basename "$(dirname "$c")")_$(basename "$c")
    r=$(WORK=$w scripts/converge.sh "$c/dut.sv" 2>&1 |
        grep -oE 'PASS_CMP|CMP_FAIL|SURELOG_FAIL|SLANG_FAIL|SLANG_NO_UHDM' | head -n 1)
    st=""
    if [ "$r" = PASS_CMP ]; then
        st=$("$STRICT" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" 2>&1 | tail -n 1)
    fi
    echo "$c $r $st"
done
