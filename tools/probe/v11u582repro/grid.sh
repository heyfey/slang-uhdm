#!/usr/bin/env bash
# grid.sh <outdir> <case dir> tag=<binary> [tag=<binary> ...]   (env passes through)
# Surelog's database and each binary's for one case; prints the case and,
# per binary, tag:verdict:md5 (EQ = uhdm-cmp equal and STRICT_EQUAL, SNE =
# uhdm-cmp equal only, NE = uhdm-cmp differs).
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
SR=${SURELOG_ROOT:-$ROOT/third_party/Surelog}; UB=$SR/build/third_party/UHDM/bin
out=$1/$(basename "$2"); c=$(realpath "$2"); shift 2
mkdir -p "$out"; cd "$out" || exit 9
[ -f slpp_all/surelog.uhdm ] || "$SR/build/bin/surelog" -parse -nobuiltin -nocache "$c/dut.sv" >surelog.log 2>&1
[ -f surelog.dump ] || "$UB/uhdm-dump" slpp_all/surelog.uhdm 2>/dev/null | sed 1d > surelog.dump
line=$(basename "$c")
for tb in "$@"; do
  t=${tb%%=*}; b=${tb#*=}; rm -f "$t.uhdm"
  "$b" "$c/dut.sv" --nobuiltin -o "$t.uhdm" >"$t.log" 2>&1; rc=$?
  [ -f "$t.uhdm" ] || { line="$line $t:FAIL$rc"; continue; }
  "$UB/uhdm-cmp" slpp_all/surelog.uhdm "$t.uhdm" >"$t.cmp" 2>&1; crc=$?
  st=$("$ROOT/build/uhdm-strictcmp" slpp_all/surelog.uhdm "$t.uhdm" 2>&1 | tail -n1)
  "$UB/uhdm-dump" "$t.uhdm" 2>/dev/null | sed 1d > "$t.dump"
  v=NE; [ $crc = 0 ] && { [[ "$st" == STRICT_EQUAL* ]] && v=EQ || v=SNE; }
  line="$line $t:$v:$(md5sum < "$t.uhdm" | cut -c1-8)"
done
echo "$line"
