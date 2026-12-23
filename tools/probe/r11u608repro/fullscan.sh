#!/bin/bash
# fullscan.sh <bin> <rows.tsv> <outroot>: every row at several -o path lengths (probe: 60 120; others: 60 100 120 200), 6 at a time; result <outroot>/len.txt
H=$(dirname "$(readlink -f "$0")"); bin=$1; rows=$2; root=$3; mkdir -p $root
[ -x "$1" ] || { echo "no binary $1"; exit 2; }
awk '{print NR, (substr($0,1,6)=="probe/" ? "P" : "S")}' $rows > $root/jobs.txt
awk '{print $1, $2}' $root/jobs.txt | xargs -P 6 -n 2 bash -c 'if [ "$1" = P ]; then export LENS="60 120"; else export LENS="60 100 120 200"; fi; timeout 900 '"$H/lenrow.sh $bin $rows $root"' $0' > $root/len.txt
