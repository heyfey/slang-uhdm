#!/bin/bash
# loadtest.sh <bin> <rows.tsv> <root>: every row 6 times, 6 runs at a time (rows interleaved), one -o path length per row
bin=$1; rows=$2; root=$3; mkdir -p $root
for k in 1 2 3 4 5 6; do seq 1 $(wc -l < $rows) | sed "s/$/ $k/"; done | xargs -P 6 -n 2 timeout 1800 $(dirname "$(readlink -f "$0")")/load1.sh $bin $rows $root > $root/md5.txt 2>/dev/null
