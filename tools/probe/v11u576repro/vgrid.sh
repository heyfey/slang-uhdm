#!/usr/bin/env bash
# vgrid.sh <work dir> <case dir>... : golden once, then pristine (P) and patched (N) binaries.
# env: PB (pristine binary), NB (binary under test), EXTRA_ENV (environment of the NB run, e.g. R11U576_OFF=1)
set -u
ROOT=$(cd "$(dirname "$(realpath "$0")")/../../.." && pwd)
UB=$ROOT/third_party/Surelog/build/third_party/UHDM/bin
SL=$ROOT/third_party/Surelog/build/bin/surelog
W=$1; shift
for c in "$@"; do
  n=$(echo "$c" | sed 's#.*/cases/##; s#.*/probe/##' | tr / _)
  wd=$W/$n; rm -rf "$wd"; mkdir -p "$wd"; cp "$c/dut.sv" "$wd/dut.sv"
  ( cd "$wd" && timeout 300 "$SL" -parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0 >surelog.log 2>&1 )
  G=$wd/slpp_all/surelog.uhdm
  [ -f "$G" ] || { echo "$n GOLDEN_FAIL"; continue; }
  line="$n"
  for tag in P N; do
    if [ $tag = P ]; then B=$PB; E=""; else B=$NB; E="${EXTRA_ENV:-}"; fi
    ( cd "$wd" && env $E timeout 300 "$B" dut.sv --single-unit --nobuiltin -o $tag.uhdm >$tag.log 2>&1 ); rc=$?
    if [ ! -f "$wd/$tag.uhdm" ]; then line="$line $tag:rc$rc"; continue; fi
    "$UB/uhdm-cmp" "$G" "$wd/$tag.uhdm" >"$wd/$tag.cmp" 2>&1; crc=$?
    st=$("$ROOT/build/uhdm-strictcmp" "$G" "$wd/$tag.uhdm" 2>&1 | tail -n 1 | cut -c1-60)
    if [ $crc -ne 0 ]; then v=NOT_EQUAL; elif [ "$st" = STRICT_EQUAL ]; then v=EQUAL; else v="STRICT[$st]"; fi
    line="$line $tag:$v"
  done
  if cmp -s "$wd/P.uhdm" "$wd/N.uhdm"; then line="$line same"; else line="$line DIFF"; fi
  echo "$line"
done
