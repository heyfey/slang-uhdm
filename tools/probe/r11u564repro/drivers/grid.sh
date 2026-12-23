#!/usr/bin/env bash
# grid.sh <slang-uhdm binary> <work dir> [case dir...]
# Runs the cases of pass 564 (tests/probe/r11u564repro/cases/*/* and
# tools/probe/r11u564repro/cases/*/* by default, or the case directories
# given) through scripts/converge.sh with the given binary, and judges each
# pair with uhdm-cmp and uhdm-strictcmp (golden first).  One line per case:
#   <grid>_<case> <CMP_EQ|CMP_FAIL|NO_DB> <strict verdict> <first LHS object>
# STRICT may name the strict comparator (default build/uhdm-strictcmp).
set -u
HERE=$(cd "$(dirname "$(realpath "$0")")" && pwd)
ROOT=$(cd "$HERE/../../../.." && pwd)
BIN=$(realpath "$1"); OUT=$2; shift 2
STRICT=${STRICT:-$ROOT/build/uhdm-strictcmp}
mkdir -p "$OUT"
cases=("$@")
if [ ${#cases[@]} -eq 0 ]; then
    cases=($(ls -d "$ROOT"/tests/probe/r11u564repro/cases/*/* "$ROOT"/tools/probe/r11u564repro/cases/*/* | sort -t/ -k1))
fi
for d in "${cases[@]}"; do
    d=$(realpath "$d")
    n=$(basename "$(dirname "$d")")_$(basename "$d")
    w=$OUT/$n
    rm -rf "$w"
    r=$(SLANG_UHDM=$BIN WORK=$w "$ROOT/scripts/converge.sh" "$d/dut.sv" 2>&1)
    if [ ! -f "$w/slang.uhdm" ] || [ ! -f "$w/slpp_all/surelog.uhdm" ]; then
        echo "$n NO_DB $(echo "$r" | head -n 1 | cut -d' ' -f1-2)"; continue
    fi
    cmp=CMP_FAIL; echo "$r" | grep -q PASS_CMP && cmp=CMP_EQ
    st=$("$STRICT" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" 2>&1 | tail -n 1)
    first=""
    [ $cmp = CMP_FAIL ] && first=$(sed -n '3p' "$w/cmp.log")
    echo "$n $cmp $st $first"
done | sort
