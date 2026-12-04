#!/usr/bin/env bash
# run1.sh <root> <tag> <bin> <outdir> <case dir>
ROOT=$1; TAG=$2; BIN=$3; OUT=$4; c=$5
n=$(basename "$(dirname "$c")")/$(basename "$c")
W=$OUT/$TAG/$n
rm -rf "$W"; mkdir -p "$W"
out=$(cd "$ROOT" && SLANG_UHDM=$BIN WORK=$W scripts/converge.sh "$c/dut.sv" 2>&1)
v=NE
if echo "$out" | grep -q SURELOG_FAIL; then v=SURELOG_FAIL; fi
if echo "$out" | grep -q 'SLANG_FAIL\|SLANG_NO_UHDM'; then v=SLANG_FAIL; fi
if echo "$out" | grep -q PASS_CMP; then
  s=$("$ROOT"/build/uhdm-strictcmp "$W/slpp_all/surelog.uhdm" "$W/slang.uhdm" 2>&1 | tail -n 1)
  if echo "$s" | grep -q STRICT_EQUAL; then v=EQUAL; else v=STRICT_NE; fi
fi
printf '%s %s %s\n' "$TAG" "$n" "$v"
