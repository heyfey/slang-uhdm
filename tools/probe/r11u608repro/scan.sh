#!/bin/bash
# scan.sh <bin> <rows.tsv> <outroot> <jobs> <settings...>: 5 runs per setting, md5 table to <outroot>/md5.txt
bin=$1; rows=$2; root=$3; jobs=$4; shift 4
[ -x "$bin" ] || { echo "no binary $bin"; exit 2; }
mkdir -p "$root/bins"
for run in 1 2 3 4 5; do d=$root/bins/$(printf "%0$((run*29))d" 0); mkdir -p $d; cp "$bin" $d/slang-uhdm; done
nrows=$(wc -l < "$rows")
for s in "$@"; do for run in 1 2 3 4 5; do for n in $(seq 1 $nrows); do echo "$s $run $n"; done; done; done |
  xargs -P "$jobs" -n 3 $(dirname "$(readlink -f "$0")")/one.sh "$bin" "$rows" "$root" > "$root/md5.txt"
