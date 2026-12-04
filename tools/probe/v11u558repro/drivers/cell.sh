#!/usr/bin/env bash
# cell.sh <case-dir> <outdir> <tag>=<binary> ...   (env passes through)
# Runs Surelog once per case (cached in <outdir>/<case>), then every binary;
# prints <case> <tag>:<EQ|SNE|NE>(<md5 prefix of its .uhdm>) per binary.
# EQ = uhdm-cmp equal and STRICT_EQUAL.  Direction: LHS = Surelog's golden.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../../.." && pwd)
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
c=$(realpath "$1"); out=$2; shift 2
n=$(basename "$c"); w=$out/$n; mkdir -p "$w"
if [ ! -f "$w/slpp_all/surelog.uhdm" ]; then
  (cd "$w" && "$ROOT/third_party/Surelog/build/bin/surelog" -parse -nobuiltin -nocache "$c/dut.sv" > surelog.log 2>&1)
fi
[ -f "$w/slpp_all/surelog.uhdm" ] || { echo "$n SURELOG_FAIL"; exit 0; }
line="$n"
for tb in "$@"; do
  t=${tb%%=*}; b=${tb#*=}
  "$b" "$c/dut.sv" --nobuiltin -o "$w/$t.uhdm" > "$w/$t.log" 2>&1; rc=$?
  if [ ! -f "$w/$t.uhdm" ]; then line="$line $t:FAIL(rc=$rc)"; continue; fi
  "$UB/uhdm-cmp" "$w/slpp_all/surelog.uhdm" "$w/$t.uhdm" > "$w/$t.cmp" 2>&1; crc=$?
  "$ROOT/build/uhdm-strictcmp" "$w/slpp_all/surelog.uhdm" "$w/$t.uhdm" > "$w/$t.strict" 2>&1
  st=$(tail -n 1 "$w/$t.strict" | awk '{print $1}')
  v=NE; [ $crc -eq 0 ] && [ "$st" = STRICT_EQUAL ] && v=EQ; [ $crc -eq 0 ] && [ "$st" != STRICT_EQUAL ] && v=SNE
  line="$line $t:$v($(md5sum < "$w/$t.uhdm" | cut -c1-8))"
done
echo "$line"
