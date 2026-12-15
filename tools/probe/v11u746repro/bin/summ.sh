#!/bin/bash
# summ.sh OUTDIR [PARAM]: per cell, golden/base/patched instance value of PARAM (default NEXT) and the arm marks.
P=${2:-NEXT}
for c in "$1"/*/; do
  n=$(basename $c); [ -f $c/g.dump ] || { echo "$n NOGOLDEN"; continue; }
  line="$n"
  for x in g p n; do
    v=$(python3 "$(dirname "$0")/pa.py" $c/$x.dump $P | grep 'work@top' | head -1 | grep -oE 'rhs=[a-z_]+ \|vpiDecompile:[^ ]{0,20}' | sed 's/|vpiDecompile://;s/rhs=constant //')
    a=$(grep -oE '\(work@top[][A-Za-z0-9_.]*\.[a-z0-9]+_mark\)' $c/$x.dump | sort -u | grep -oE '[a-z]_mark' | cut -c1 | tr -d '\n')
    line="$line | $x:$v $a"
  done
  echo "$line"
done
