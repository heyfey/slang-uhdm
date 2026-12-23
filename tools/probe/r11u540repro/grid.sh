#!/usr/bin/env bash
# grid.sh <slang-uhdm binary> <workdir> <case dir>... : one line per case,
# <case> <uhdm-cmp verdict> <strict verdict>. Needs SURELOG, UHDM_CMP,
# UHDM_DUMP and STRICT_CMP set (run it under the machine's heavy lock).
set -u
BIN=$1; OUT=$2; shift 2
for c in "$@"; do
  n=$(basename "$(dirname "$c")")/$(basename "$c")
  w=$OUT/$n; rm -rf "$w"; mkdir -p "$w"
  ( cd "$w" && "$SURELOG" -parse -nobuiltin -nocache "$c/dut.sv" > surelog.log 2>&1 )
  G=$w/slpp_all/surelog.uhdm
  "$BIN" "$c/dut.sv" --nobuiltin -o "$w/slang.uhdm" > "$w/slang.log" 2>&1
  if [ ! -f "$G" ] || [ ! -f "$w/slang.uhdm" ]; then echo "$n NO_DB"; continue; fi
  "$UHDM_DUMP" "$G" 2>/dev/null | sed 1d > "$w/g.dump"
  "$UHDM_DUMP" "$w/slang.uhdm" 2>/dev/null | sed 1d > "$w/o.dump"
  diff "$w/g.dump" "$w/o.dump" > "$w/dump.diff"
  if "$UHDM_CMP" "$G" "$w/slang.uhdm" > "$w/cmp.log" 2>&1; then cv=CMP_EQUAL; else cv=CMP_FAIL; fi
  "$STRICT_CMP" "$G" "$w/slang.uhdm" > "$w/strict.log" 2>&1
  sv=$(tail -n 1 "$w/strict.log")
  echo "$n $cv [$sv] dumpdiff=$(grep -c '^[<>]' "$w/dump.diff") md5=$(md5sum < "$w/slang.uhdm" | cut -c1-8)"
done
