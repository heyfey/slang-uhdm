#!/usr/bin/env bash
# grid2.sh <work> <binA> <binB> <case dir>... — Surelog once per case, then two
# slang-uhdm binaries (A = pristine, B = patched); prints uhdm-cmp rc and the
# strict verdict of each, and whether A and B wrote the same bytes.
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
W=$1; A=$2; B=$3; shift 3
for c in "$@"; do
  n=$(basename "$(dirname "$c")")/$(basename "$c")
  wd=$W/$(echo "$n" | tr / _); rm -rf "$wd"; mkdir -p "$wd"
  (cd "$wd" && $ROOT/third_party/Surelog/build/bin/surelog -parse -nobuiltin -nocache "$c/dut.sv" >surelog.log 2>&1)
  G=$wd/slpp_all/surelog.uhdm
  [ -f "$G" ] || { echo "$n SURELOG_FAIL"; continue; }
  line="$n"
  for tag in A B; do
    bin=$A; [ $tag = B ] && bin=$B
    "$bin" "$c/dut.sv" --nobuiltin -o "$wd/$tag.uhdm" >"$wd/$tag.log" 2>&1; rc=$?
    if [ ! -f "$wd/$tag.uhdm" ]; then line="$line | $tag:rc=$rc NOOUT"; continue; fi
    $UB/uhdm-cmp "$G" "$wd/$tag.uhdm" >/dev/null 2>&1; crc=$?
    st=$($ROOT/build/uhdm-strictcmp "$G" "$wd/$tag.uhdm" 2>&1 | tail -n 1)
    line="$line | $tag:cmp=$crc ${st:0:60}"
  done
  cmp -s "$wd/A.uhdm" "$wd/B.uhdm" && line="$line | SAMEBYTES" || line="$line | DIFFBYTES"
  echo "$line"
done
