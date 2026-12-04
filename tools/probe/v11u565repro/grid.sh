#!/usr/bin/env bash
# (copied from tools/probe/v11u560repro/grid2.sh; a cell also prints the md5 of the database when MD5=1)
# grid2.sh <out> <case-dir>... : run Surelog once per case (all *.sv of the case dir, dut.sv first, or FILES file),
# then each binary in BINS (name=path ...), report cmp rc + strict verdict per binary.
# extra args: SLFLAGS (surelog), SUFLAGS (slang-uhdm)
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
SL=$ROOT/third_party/Surelog/build/bin/surelog
CMP=$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-cmp
DUMP=$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-dump
ST=$ROOT/build/uhdm-strictcmp
OUT=$(realpath -m "$1"); shift
CASES=(); for c in "$@"; do CASES+=("$(realpath "$c")"); done
for c in "${CASES[@]}"; do
  if [ -n "${FULLNAME:-}" ]; then n=$(echo "$c" | sed "s|.*/probe/||; s|/|_|g"); else n=$(basename "$(dirname "$c")")/$(basename "$c"); fi; w=$OUT/$n
  rm -rf "$w"; mkdir -p "$w"; cd "$w"
  if [ -f "$c/FILES" ]; then files=$(sed "s#^#$c/#" "$c/FILES" | tr '\n' ' '); else files="$c/dut.sv"; fi
  $SL -parse -nobuiltin -nocache ${SLFLAGS:-} $files > surelog.log 2>&1
  G=$(ls $w/slpp_*/surelog.uhdm 2>/dev/null | head -1); G=${G:-$w/none}
  line=$(printf '%-34s' "$n")
  [ -f "$G" ] || { echo "$line SURELOG_FAIL"; continue; }
  $DUMP $G 2>/dev/null | sed 1d > golden.dump
  for b in $BINS; do
    nm=${b%%=*}; p=${b#*=}
    $p $files --nobuiltin ${SUFLAGS:-} -o $nm.uhdm > $nm.log 2>&1; rc=$?
    if [ ! -f $nm.uhdm ]; then line="$line $nm:FAIL($rc)"; continue; fi
    $DUMP $nm.uhdm 2>/dev/null | sed 1d > $nm.dump
    $CMP $G $nm.uhdm > $nm.cmp 2>&1; crc=$?
    s=$($ST $G $nm.uhdm 2>/dev/null | tail -n 1 | awk '{print $1}')
    if [ $crc = 0 ] && [ "$s" = STRICT_EQUAL ]; then v=EQ; elif [ $crc = 0 ]; then v=SNE; else v=NE; fi
    if [ -n "${MD5:-}" ]; then v="$v/$(md5sum < $nm.uhdm | cut -c1-6)"; fi
    line="$line $nm:$v"
  done
  echo "$line"
done
