#!/usr/bin/env bash
# loc.sh <workdir> <SWITCH> <dut.sv>... — uhdm-dump of PAT with the law on
# against R11U574_<SWITCH>_OFF=1; per case: same | spans-only |
# spans+parent | OTHER <n> lines (anything but a span or a parent differs).
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
D=$ROOT/third_party/Surelog/build/third_party/UHDM/bin/uhdm-dump
B=${PAT:?}
W=$1; SW=$2; shift 2
mkdir -p $W
norm() { sed -E 's/, line:[0-9]+:[0-9]+, endln:[0-9]+:[0-9]+//' "$1"; }
normp() { norm "$1" | awk '/\|vpiParent:/{skip=1; next} skip==1{skip=0; next} {print}'; }
for f in "$@"; do
  n=$(echo $f | sed 's|.*/cases/||; s|/dut.sv||' | tr / _)
  w=$W/$SW.$n; mkdir -p $w
  (cd $w && $B $f --nobuiltin -o on.uhdm >/dev/null 2>&1; env R11U574_${SW}_OFF=1 $B $f --nobuiltin -o off.uhdm >/dev/null 2>&1)
  if cmp -s $w/on.uhdm $w/off.uhdm; then echo "$SW $n same"; continue; fi
  $D $w/on.uhdm 2>/dev/null | sed 1d > $w/on.d; $D $w/off.uhdm 2>/dev/null | sed 1d > $w/off.d
  if diff -q <(norm $w/on.d) <(norm $w/off.d) >/dev/null; then echo "$SW $n spans-only"; continue; fi
  if diff -q <(normp $w/on.d) <(normp $w/off.d) >/dev/null; then echo "$SW $n spans+parent"; continue; fi
  echo "$SW $n OTHER $(diff <(normp $w/on.d) <(normp $w/off.d) | grep -c '^[<>]') lines ($w)"
done
