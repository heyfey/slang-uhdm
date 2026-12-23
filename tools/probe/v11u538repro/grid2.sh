#!/usr/bin/env bash
# grid2.sh <pristine> <patched> <workdir> <case dir>...   (run under heavy lock)
# <case> P:<cmp><strict> N:<cmp><strict> SAME|DIFFDB  ; '=' equal '!' not
set -u
PB=$1; NB=$2; WD=$3; shift 3
GC=${GCACHE:-/tmp/v538-grid-goldens}; mkdir -p $GC
for c in "$@"; do
  c=${c%/}; n=$(basename "$(dirname "$c")")/$(basename "$c")
  w=$WD/${n//\//_}; rm -rf "$w"; mkdir -p "$w"; cp "$c/dut.sv" $w/dut.sv
  h=$(md5sum < "$c/dut.sv" | cut -c1-16)
  if [ ! -s "$GC/$h.uhdm" ]; then
    ( cd $w && timeout 300 "$SURELOG" -parse -nobuiltin -nocache -sv dut.sv -mt 0 -mp 0 > surelog.log 2>&1 )
    [ -f $w/slpp_all/surelog.uhdm ] && cp $w/slpp_all/surelog.uhdm "$GC/$h.uhdm"
  fi
  if [ ! -s "$GC/$h.uhdm" ]; then echo "$n SURELOG_FAIL"; continue; fi
  G=$GC/$h.uhdm; out="$n"
  for t in P N; do
    B=$PB; [ $t = N ] && B=$NB
    ( cd $w && timeout 120 "$B" dut.sv --single-unit --nobuiltin -o $w/$t.uhdm > $w/$t.log 2>&1 ); rc=$?
    if [ ! -s $w/$t.uhdm ]; then out="$out $t:FAIL($rc)"; continue; fi
    if "$UHDM_CMP" $G $w/$t.uhdm > $w/$t.cmp 2>&1; then cm='='; else cm='!'; fi
    if "$STRICT_CMP" $G $w/$t.uhdm > $w/$t.strict 2>&1; then st='='; else st='!'; fi
    out="$out $t:$cm$st"
  done
  if [ -s $w/P.uhdm ] && [ -s $w/N.uhdm ]; then
    "$UHDM_DUMP" $w/P.uhdm 2>/dev/null | sed 1d > $w/P.dump; "$UHDM_DUMP" $w/N.uhdm 2>/dev/null | sed 1d > $w/N.dump
    "$UHDM_DUMP" $G 2>/dev/null | sed 1d > $w/G.dump
    cmp -s $w/P.dump $w/N.dump && out="$out SAME" || out="$out DIFFDB"
  fi
  echo "$out"
done
