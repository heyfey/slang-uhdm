#!/bin/bash
# grid.sh <slang-uhdm binary> <workdir> <case dir>...   (run under the heavy lock)
# Per case: scripts/converge.sh on dut.sv; prints PASS_CMP/CMP_FAIL and the first LHS/RHS lines.
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
BIN=$1; OUT=$2; shift 2
[ -x "$BIN" ] || { echo "no binary $BIN"; exit 9; }
for c in "$@"; do
  n=$(basename "$c"); w=$OUT/$n; rm -rf "$w"; mkdir -p "$w"
  v=$(SLANG_UHDM=$BIN WORK=$w "$ROOT/scripts/converge.sh" "$c/dut.sv" | grep -E 'PASS_CMP|CMP_FAIL|FAIL|UNSUPP' | cut -d' ' -f1 | tr '\n' ' ')
  h=$(grep -m2 -E '^(LHS|RHS)' "$w/cmp.log" 2>/dev/null | tr '\n' ' ' | cut -c1-200)
  echo "$n $v $h"
done
