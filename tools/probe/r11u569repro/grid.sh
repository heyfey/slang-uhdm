#!/usr/bin/env bash
# grid.sh <out dir> <case dir>... : runs scripts/converge.sh and the strict
# comparator on each case's dut.sv with SLANG_UHDM (default build/slang-uhdm);
# prints one verdict line per case: EQUAL | STRICT_NOTEQUAL | CMP_NOTEQUAL.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
OUT=$1; shift
for c in "$@"; do
  n=$(echo "$c" | sed 's#.*/cases/##; s#/$##; s#/#_#g')
  w=$OUT/$n; rm -rf "$w"; mkdir -p "$w"
  WORK=$w "$ROOT/scripts/converge.sh" "$c/dut.sv" >"$w/conv.txt" 2>&1
  if grep -q PASS_CMP "$w/conv.txt"; then
    if "$ROOT/build/uhdm-strictcmp" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" >"$w/strict.txt" 2>&1 \
       && grep -q STRICT_EQUAL "$w/strict.txt"; then v=EQUAL; else v="STRICT_NOTEQUAL $(grep -m1 -E 'differ' "$w/strict.txt")"; fi
  else
    v="CMP_NOTEQUAL $(grep -m1 -E '^(SURELOG_FAIL|SLANG_FAIL)' "$w/conv.txt")"
  fi
  echo "$n $v"
done
