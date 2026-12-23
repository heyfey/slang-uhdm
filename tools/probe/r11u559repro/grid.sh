#!/usr/bin/env bash
# grid.sh <slang-uhdm binary> <work dir> [case dir...]
# Judges every case of pass 559 (tests/probe/r11u559repro/cases and the
# residues under tools/probe/r11u559repro/cases) against Surelog's golden:
# EQUAL = uhdm-cmp equal and uhdm-strictcmp STRICT_EQUAL, STRICT_NE = uhdm-cmp
# equal only, NE = uhdm-cmp different. Run it once on the pristine binary and
# once on the pass binary; with R11U559_OFF=1 the pass binary reads as pristine.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
BIN=$(realpath "$1")
WORKDIR=$2
shift 2
if [ $# -eq 0 ]; then
    set -- "$ROOT"/tests/probe/r11u559repro/cases/*/* "$ROOT"/tools/probe/r11u559repro/cases/*/*
fi
for c in "$@"; do
    [ -f "$c/dut.sv" ] || continue
    n=$(basename "$(dirname "$c")")/$(basename "$c")
    W=$WORKDIR/$n
    out=$(cd "$ROOT" && SLANG_UHDM=$BIN WORK=$W scripts/converge.sh "$c/dut.sv" 2>&1)
    v=NE
    if echo "$out" | grep -q PASS_CMP; then
        s=$("$ROOT"/build/uhdm-strictcmp "$W/slpp_all/surelog.uhdm" "$W/slang.uhdm" 2>&1 | tail -n 1)
        if echo "$s" | grep -q STRICT_EQUAL; then v=EQUAL; else v=STRICT_NE; fi
    fi
    printf '%-36s %s\n' "$n" "$v"
done
