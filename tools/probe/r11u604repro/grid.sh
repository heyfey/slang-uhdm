#!/usr/bin/env bash
# grid.sh <outdir> <binary> <dut.sv>...  -- converge.sh on each case (two at a
# time), then uhdm-strictcmp golden (LHS) against ours (RHS).  Prints
# "<cmp> <strict> <case>" per case and keeps each case's strict report in
# <outdir>/<case>/strict.txt.
set -u
OUT=$1; BIN=$2; shift 2
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
STRICT=${STRICT:-$ROOT/build/uhdm-strictcmp}
mkdir -p "$OUT"
printf '%s\n' "$@" | xargs -P 2 -I{} bash -c '
  c={}; n=$(echo "$c" | sed "s#.*/r11u604repro/##; s#.*/v11u604repro/##; s#/dut.sv##; s#/#__#g")
  w='"$OUT"'/$n
  r=$(SLANG_UHDM='"$BIN"' WORK=$w '"$ROOT"'/scripts/converge.sh "$c" --single-unit 2>&1 | grep -oE "PASS_CMP|CMP_FAIL|SURELOG_FAIL|SLANG_FAIL" | tr "\n" " ")
  s=NA
  if [ -f $w/slpp_all/surelog.uhdm ] && [ -f $w/slang.uhdm ]; then
    '"$STRICT"' $w/slpp_all/surelog.uhdm $w/slang.uhdm > $w/strict.txt 2>&1
    s=$(tail -n 1 $w/strict.txt | tr " " "_")
  fi
  echo "$r$s $n"' | sort -k3
