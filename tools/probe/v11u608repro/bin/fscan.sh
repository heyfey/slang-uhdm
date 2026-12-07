#!/bin/bash
# fscan.sh <bin> <rows.tsv> <outroot>: every row at -o total lengths LENS (default 80 100 120 200), 6 at a time; result <outroot>/len.txt
bin=$1; rows=$2; root=$3; mkdir -p $root
[ -x "$bin" ] || { echo "no binary $bin"; exit 2; }
export LENS="${LENS:-80 100 120 200}"
seq 1 $(wc -l < $rows) | xargs -P 6 -I{} timeout 1800 $(dirname "$(readlink -f "$0")")/lens.sh $bin $rows $root {} > $root/len.txt 2>$root/err.txt
