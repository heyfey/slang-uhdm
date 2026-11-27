#!/usr/bin/env bash
# grid.sh BIN OUT CASE_DIR... -- r11u550: run each case's dut.sv through
# scripts/converge.sh on BIN and the strict comparator; one verdict line per
# case: <case> <CMP: EQ|NE> <STRICT: EQ|NE|-> (DUMP_MATCH also printed).
# Run it under the heavy lock (it runs surelog, slang-uhdm and uhdm-cmp).
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
BIN=$(realpath "$1"); OUT=$2; shift 2
STRICT=${STRICT_CMP:-$ROOT/build/uhdm-strictcmp}
mkdir -p "$OUT"
for c in "$@"; do
  c=${c%/}; tag=$(echo "$c" | sed 's#.*/cases/##; s#/#_#g')
  w=$OUT/$tag; rm -rf "$w"; mkdir -p "$w"
  r=$(WORK=$w SLANG_UHDM=$BIN "$ROOT/scripts/converge.sh" "$c/dut.sv" 2>&1)
  cmp=NE; echo "$r" | grep -q PASS_CMP && cmp=EQ
  dm=$(echo "$r" | grep -o 'DUMP_MATCH\|DUMP_DIFF [0-9]*')
  st=-
  if [ -f "$w/slpp_all/surelog.uhdm" ] && [ -f "$w/slang.uhdm" ]; then
    if "$STRICT" "$w/slpp_all/surelog.uhdm" "$w/slang.uhdm" > "$w/strict.log" 2>&1; then st=EQ; else st=NE; fi
  fi
  echo "$tag $cmp $st $dm"
done
