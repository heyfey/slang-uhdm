#!/usr/bin/env bash
# run_cases.sh <outdir> <binary> <dut.sv>...  -- converge.sh on each case
# (two at a time); prints "<verdict> <case>" per case.  LHS golden, RHS ours.
set -u
OUT=$1; BIN=$2; shift 2
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
mkdir -p "$OUT"
printf '%s\n' "$@" | xargs -P 2 -I{} bash -c '
  c={}; n=$(echo "$c" | sed "s#.*/probe/##; s#/dut.sv##; s#/#__#g")
  r=$(SLANG_UHDM='"$BIN"' WORK='"$OUT"'/$n '"$ROOT"'/scripts/converge.sh "$c" 2>&1 | grep -oE "DUMP_MATCH|DUMP_DIFF|PASS_CMP|CMP_FAIL|SURELOG_FAIL|SLANG_FAIL" | tr "\n" " ")
  echo "$r $n"'
