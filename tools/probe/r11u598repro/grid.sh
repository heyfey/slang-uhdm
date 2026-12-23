#!/usr/bin/env bash
# grid.sh <out-dir> <case-dir>...   Run every case (a directory holding dut.sv)
# through scripts/converge.sh with $SLANG_UHDM and the strict comparator;
# print one verdict line per case: STRICT_EQUAL | STRICT_NOTEQUAL | CMP_FAIL.
# The dumps stay under <out-dir>/<case name>/ for reading.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
OUT=$(mkdir -p "$1" && realpath "$1"); shift
STRICT=${STRICT:-$ROOT/build/uhdm-strictcmp}
for c in "$@"; do
  n=$(basename "$c"); w=$OUT/$n; rm -rf "$w"; mkdir -p "$w"
  r=$(WORK=$w "$ROOT/scripts/converge.sh" "$c/dut.sv" 2>&1)
  if echo "$r" | grep -q PASS_CMP; then
    if "$STRICT" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" >"$w/strict.log" 2>&1; then v=STRICT_EQUAL; else v=STRICT_NOTEQUAL; fi
  elif echo "$r" | grep -q CMP_FAIL; then v=CMP_FAIL
  else v="ERROR $(echo "$r" | head -1)"; fi
  printf '%-40s %s\n' "$n" "$v"
done
