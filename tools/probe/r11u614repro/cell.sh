#!/bin/bash
# cell.sh <workdir> <dut.sv> [extra slang-uhdm args]
# One grid cell: Surelog's golden (built once per workdir, rebuilt with GOLD=1),
# the binary $BIN (default build/slang-uhdm) written as <TAG>.uhdm (default o),
# uhdm-dump of both, uhdm-cmp and uhdm-strictcmp.  Prints
#   EQ | SN | NE  rc=<slang-uhdm rc>  difflines=<dump diff lines>  <workdir>
# EQ = uhdm-cmp equal and STRICT_EQUAL; SN = uhdm-cmp equal, strict differs.
# Direction: golden (Surelog) first, ours second.
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
S=$ROOT/third_party/Surelog/build/bin/surelog
d=$1; src=$(realpath "$2"); shift 2
mkdir -p "$d"; cd "$d" || exit 9
if [ ! -f slpp_all/surelog.uhdm ] || [ -n "$GOLD" ]; then
  "$S" -parse -nobuiltin -nocache $SLFLAGS "$src" > sl.log 2>&1
  "$UB/uhdm-dump" slpp_all/surelog.uhdm 2>/dev/null | sed 1d > g.dump
fi
tag=${TAG:-o}
"${BIN:-$ROOT/build/slang-uhdm}" "$src" --nobuiltin -o "$tag.uhdm" "$@" > "$tag.log" 2>&1; rc=$?
"$UB/uhdm-dump" "$tag.uhdm" 2>/dev/null | sed 1d > "$tag.dump"
"$UB/uhdm-cmp" slpp_all/surelog.uhdm "$tag.uhdm" > "$tag.cmp" 2>&1; c=$?
"$ROOT/build/uhdm-strictcmp" slpp_all/surelog.uhdm "$tag.uhdm" > "$tag.strict" 2>&1; sc=$?
v=EQ; [ $sc = 2 ] && v=SN; [ $c != 0 ] && v=NE
echo "$v rc=$rc difflines=$(diff g.dump "$tag.dump" | grep -c '^[<>]') $d"
