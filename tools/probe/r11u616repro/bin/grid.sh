#!/usr/bin/env bash
# grid.sh <binary>  (env: OUT scratch dir, IDLIST object lister)
# grid.sh <binary> <tag> <case.sv|casedir>...  -> one line per case: verdict
# Probe-harness flags (check_probe.py). BUILTIN=1 drops -nobuiltin on both sides.
# EXTRA: extra slang-uhdm args (e.g. --elabuhdm), SLEXTRA: extra surelog args.
set -u
WT=$(cd "$(dirname "$(realpath "$0")")/../../../.." && pwd)
OUT=${OUT:?set OUT to a scratch directory}
BIN=$1; TAG=$2; shift 2
UB=$WT/third_party/Surelog/build/third_party/UHDM/bin
SL=$WT/third_party/Surelog/build/bin/surelog
one() {
  local c=$1 f n w
  if [ -d "$c" ]; then f=$c/dut.sv; n=$(basename "$c"); else f=$c; n=$(basename "$c" .sv); fi
  w=$OUT/$TAG/$n; rm -rf "$w"; mkdir -p "$w"; cp "$f" "$w/dut.sv"
  local nb="-nobuiltin" nb2="--nobuiltin"
  [ "${BUILTIN:-0}" = 1 ] && { nb=""; nb2=""; }
  ( cd "$w" && "$SL" -parse $nb -nocache -sv dut.sv -mt 0 -mp 0 ${SLEXTRA:-} > surelog.log 2>&1 )
  ( cd "$w" && "$BIN" dut.sv --single-unit $nb2 ${EXTRA:-} -o slang.uhdm > slang.log 2>&1 )
  local g=$w/slpp_all/surelog.uhdm o=$w/slang.uhdm
  if [ ! -f "$o" ] || [ ! -f "$g" ]; then echo "$n NORUN"; return; fi
  "$UB/uhdm-dump" "$g" 2>/dev/null | sed 1d > "$w/surelog.dump"
  "$UB/uhdm-dump" "$o" 2>/dev/null | sed 1d > "$w/slang.dump"
  diff "$w/surelog.dump" "$w/slang.dump" > "$w/dump.diff"
  "$UB/uhdm-cmp" "$g" "$o" > "$w/cmp2.log" 2>&1; local rc=$?
  local st; st=$("$WT/build/uhdm-strictcmp" "$g" "$o" 2>&1 | grep -m1 -oE "^STRICT_[A-Z]+")
  "${IDLIST:?set IDLIST to an object lister}" "$g" | cut -d' ' -f2- | sort > "$w/id.g" 2>/dev/null
  "${IDLIST:?set IDLIST to an object lister}" "$o" | cut -d' ' -f2- | sort > "$w/id.o" 2>/dev/null
  if [ $rc -eq 0 ] && [ "$st" = STRICT_EQUAL ]; then echo "$n EQUAL";
  elif [ $rc -eq 0 ]; then echo "$n STRICT_NOTEQUAL";
  else echo "$n NOT_EQUAL"; fi
}
export -f one; export OUT BIN TAG WT UB SL
for c in "$@"; do one "$c"; done
