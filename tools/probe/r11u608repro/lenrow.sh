#!/bin/bash
# lenrow.sh <bin> <rows.tsv> <outroot> <rowno>: run one row with -o paths of several total lengths (LENS env), print "rowno id md5..." ; keep the databases only when they differ
bin=$1; rows=$2; root=$3; n=$4
export ROW=$(sed -n "${n}{p;q}" "$rows")
id=$(printf '%s' "$ROW" | cut -f1)
d=$root/w/$n; mkdir -p $d
out="$n $id"; declare -A seen
for L in ${LENS:-60 100 120 140 200}; do
  need=$(( L - ${#d} - 6 )); p=$d/$(printf "%0${need}d" 0).uhdm
  $(dirname "$(readlink -f "$0")")/run1.sh "$bin" "$p" > /dev/null
  m=$( { md5sum < "$p"; } 2>/dev/null | cut -c1-32); m=${m:-NONE}; out="$out $m"; seen[$m]=1
done
if [ ${#seen[@]} -le 1 ]; then rm -rf $d; fi
echo "$out"
