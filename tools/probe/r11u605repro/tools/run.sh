#!/usr/bin/env bash
# run.sh <root> <out> <tag> <bin> <cell-dir>...: golden (once per cell, kept) and
# the binary's database; dumps and the strict verdict per cell into <out>/<cell>/.
set -u
ROOT=$1; OUT=$2; TAG=$3; BIN=$4; shift 4
SL=$ROOT/third_party/Surelog/build/bin/surelog
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
for c in "$@"; do
  n=$(basename "$c"); w=$OUT/$n; mkdir -p "$w"
  src=$(realpath "$c/dut.sv")
  if [ ! -f "$w/g.dump" ]; then
    (cd "$w" && "$SL" -parse -nobuiltin -nocache "$src" >surelog.log 2>&1)
    "$UB/uhdm-dump" "$w/slpp_all/surelog.uhdm" 2>/dev/null | sed 1d >"$w/g.dump"
  fi
  "$BIN" "$src" --nobuiltin -o "$w/$TAG.uhdm" >"$w/$TAG.log" 2>&1
  "$UB/uhdm-dump" "$w/$TAG.uhdm" 2>/dev/null | sed 1d >"$w/$TAG.dump"
  if "$UB/uhdm-cmp" "$w/slpp_all/surelog.uhdm" "$w/$TAG.uhdm" >"$w/$TAG.cmp" 2>&1; then
    if "$ROOT/build/uhdm-strictcmp" "$w/slpp_all/surelog.uhdm" "$w/$TAG.uhdm" >"$w/$TAG.strict" 2>&1; then v=STRICT_EQUAL; else v=STRICT_NOTEQUAL; fi
  else v=CMP_FAIL; fi
  echo "$v" >"$w/$TAG.verdict"
done
