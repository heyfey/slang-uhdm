#!/bin/bash
# load1.sh <bin> <rows.tsv> <root> <rowno> <rep>: one run, prints "rowno rep md5"
bin=$1; rows=$2; root=$3; n=$4; k=$5
export ROW=$(sed -n "${n}{p;q}" "$rows")
p=$root/w/$(printf %03d $n)/r$k.uhdm
$(dirname "$(readlink -f "$0")")/../../r11u608repro/run1.sh "$bin" "$p" > /dev/null
echo "$n $k $( { md5sum < "$p"; } 2>/dev/null | cut -c1-32)"; rm -f "$p"
