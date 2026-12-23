#!/bin/bash
# lens.sh <bin> <rows.tsv> <outroot> <rowno> : md5 of the row at each length in LENS; env passes through (R11U608_OFF etc.)
bin=$1; rows=$2; root=$3; n=$4
export ROW=$(sed -n "${n}{p;q}" "$rows")
id=$(printf '%s' "$ROW" | cut -f1)
d=$root/w/$n; mkdir -p $d
out="$n $id"
for L in ${LENS:-60 100 120 200}; do
  need=$(( L - ${#d} - 6 )); p=$d/$(printf "%0${need}d" 0).uhdm
  $(dirname "$(readlink -f "$0")")/../../r11u608repro/run1.sh "$bin" "$p" > /dev/null
  m=$( { md5sum < "$p"; } 2>/dev/null | cut -c1-32); m=${m:-NONE}; out="$out $m"
  [ -n "$KEEP" ] && cp "$p" $d/L$L.uhdm 2>/dev/null
  rm -f "$p"
done
echo "$out"
