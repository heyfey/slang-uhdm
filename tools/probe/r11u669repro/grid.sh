#!/bin/bash
# grid.sh <out dir> <case dir>...: per case and view, the number of objects in
# the file and of objects a walk from the designs does not reach, for Surelog
# (with and without its collection), the base binary and the law's binary.
# Environment: SURELOG (the pinned surelog), BASE and LAWBIN (two slang-uhdm
# binaries), IDLIST (built from tools/probe/r11u608repro/idlist.cpp), UNREACH
# (built from unreach.cpp beside this script).
set -u
out=$1; shift
for c in "$@"; do
  n=$(basename "$c"); f=$(cd "$c" && pwd)/dut.sv
  for view in folded elab; do
    sf=""; of=""; [ $view = elab ] && { sf="-elabuhdm"; of="--elabuhdm"; }
    line="$n $view"
    for g in gc nogc; do
      o="$out/$n/$view/sl_$g"; mkdir -p "$o"
      (cd "$o" && "$SURELOG" -parse -sverilog -nobuiltin $sf -$g "$f" -o "$o" > "$o/log.txt" 2>&1)
      u=$(find "$o" -name surelog.uhdm | head -n 1)
      line="$line surelog-$g=$("$IDLIST" "$u" | wc -l)/$("$UNREACH" "$u" | wc -l)"
    done
    for b in base law; do
      bin=$BASE; [ $b = law ] && bin=$LAWBIN
      o="$out/$n/$view/$b.uhdm"
      "$bin" $of --nobuiltin -o "$o" "$f" > "$out/$n/$view/$b.log" 2>&1; rc=$?
      line="$line $b=$("$IDLIST" "$o" | wc -l)/$("$UNREACH" "$o" | wc -l)(exit $rc)"
    done
    echo "$line"
  done
done
