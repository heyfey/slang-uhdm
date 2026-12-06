#!/usr/bin/env bash
# vgrid.sh <out-dir> <case-dir>...   Three-way run per case: Surelog (golden),
# $PRIS (pristine binary), $PAT (patched binary).  Prints the strict verdict of
# each binary (SE STRICT_EQUAL, SN STRICT_NOTEQUAL, CF uhdm-cmp different),
# whether the patched bytes moved, and ref3.py's judgement of every reference
# the patch writes differently.  Locations from the environment:
# SURELOG_ROOT (default third_party/Surelog), STRICT (default build/uhdm-strictcmp).
set -u
HERE=$(cd "$(dirname "$(realpath "$0")")" && pwd)
ROOT=$(cd "$HERE/../../.." && pwd)
SR=${SURELOG_ROOT:-$ROOT/third_party/Surelog}
DUMP=$SR/build/third_party/UHDM/bin/uhdm-dump
CMP=$SR/build/third_party/UHDM/bin/uhdm-cmp
STRICT=${STRICT:-$ROOT/build/uhdm-strictcmp}
OUT=$(mkdir -p "$1" && realpath "$1"); shift
for c in "$@"; do
  n=$(basename "$(dirname "$c")")_$(basename "$c"); w=$OUT/$n; rm -rf "$w"; mkdir -p "$w"
  src=$(realpath "$c/dut.sv")
  (cd "$w" && "$SR/build/bin/surelog" -parse -nobuiltin -nocache "$src" >surelog.log 2>&1)
  if [ ! -f "$w/slpp_all/surelog.uhdm" ]; then echo "$n SURELOG_FAIL"; continue; fi
  "$DUMP" "$w/slpp_all/surelog.uhdm" 2>/dev/null | sed 1d > "$w/g.dump"
  for b in pris pat; do
    bin=$PRIS; [ $b = pat ] && bin=$PAT
    (cd "$w" && "$bin" "$src" --nobuiltin -o $b.uhdm >$b.log 2>&1) || echo "$n ${b}_FAIL"
    "$DUMP" "$w/$b.uhdm" 2>/dev/null | sed 1d > "$w/$b.dump"
    if "$CMP" "$w/slpp_all/surelog.uhdm" "$w/$b.uhdm" >/dev/null 2>&1; then
      if "$STRICT" "$w/slpp_all/surelog.uhdm" "$w/$b.uhdm" >"$w/$b.strict" 2>&1; then v=SE; else v=SN; fi
    else v=CF; fi
    eval "v_$b=$v"
  done
  same=$(cmp -s "$w/pris.uhdm" "$w/pat.uhdm" && echo same || echo moved)
  r=$(python3 "$HERE/ref3.py" "$w/g.dump" "$w/pris.dump" "$w/pat.dump" 2>"$w/ref3.err")
  printf '%-34s pris=%s pat=%s %s %s\n' "$n" "$v_pris" "$v_pat" "$same" "$r"
done
