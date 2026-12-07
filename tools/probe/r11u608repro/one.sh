#!/bin/bash
# one.sh <bin> <rows.tsv> <outroot> <setting> <run> <rowno>: one run of one row under one setting.
bin=$1; rows=$2; root=$3; set_=$4; run=$5; n=$6
export ROW=$(sed -n "${n}{p;q}" "$rows")
id=$(printf '%s' "$ROW" | cut -f1 | tr / _)
R=$(dirname "$(readlink -f "$0")")/run1.sh
pad() { printf "%0${1}d" 0; }
case $set_ in
  base)    o=$root/$set_/r$run/$id.uhdm; $R "$bin" "$o" ;;
  olen)    p=$(pad $((run*37))); o=$root/$set_/r$run/$p/$id.uhdm; $R "$bin" "$o" ;;
  odepth)  p=$(for i in $(seq 1 $((run*3))); do printf 'd/'; done); o=$root/$set_/r$run/${p}$id.uhdm; $R "$bin" "$o" ;;
  envi)    o=$root/$set_/r$run/$id.uhdm; $R "$bin" "$o" env -i ;;
  envlong) o=$root/$set_/r$run/$id.uhdm; BIG=$(pad $((run*20000))) $R "$bin" "$o" ;;
  envhome) o=$root/$set_/r$run/$id.uhdm; HOME=/nonexistent$run LANG=C.UTF-8 LC_ALL=C $R "$bin" "$o" ;;
  noaslr)  o=$root/$set_/r$run/$id.uhdm; $R "$bin" "$o" setarch "$(uname -m)" -R ;;
  binpath) b=$root/bins/$(pad $((run*29)))/slang-uhdm; o=$root/$set_/r$run/$id.uhdm; $R "$b" "$o" ;;
  srccopy) a=$(printf '%s' "$ROW" | cut -f3); c=$(printf '%s' "$ROW" | cut -f2)
           if [[ "$a" == *'../'* || "$a" == *'"/'* ]]; then echo "$set_ $run $n SKIP"; exit 0; fi
           dst=$root/src/r$run/$(pad $((run*23)))/$id; rm -rf "$dst"; mkdir -p "$(dirname "$dst")"; cp -r "$c" "$dst"
           o=$root/$set_/r$run/$id.uhdm; CWD_OVERRIDE=$dst $R "$bin" "$o" ;;
  *) echo bad setting; exit 2 ;;
esac >/dev/null
echo "$set_ $run $n $(md5sum < "$o" 2>/dev/null | cut -c1-32)" 
