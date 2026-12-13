#!/bin/bash
# swoff.sh <bin> <out root> <grid dir d> <grid dir e> <ref file: p or n> <env var>...
B=$1; O=$2; GD=$3; GE=$4; REF=$5; shift 5
for v in "$@"; do
  for m in d e; do
    G=$GD; F=""; [ $m = e ] && { G=$GE; F=--elabuhdm; }
    mkdir -p $O/$v/$m
    ls $G | xargs -P 4 -I{} sh -c "env $v=1 $B \"\$(cat $O/srcmap/{})\" $F --nobuiltin -o $O/$v/$m/{}.uhdm > /dev/null 2>&1"
    s=0; t=0; bad=""
    for c in $(ls $G); do t=$((t+1)); cmp -s $G/$c/$REF.uhdm $O/$v/$m/$c.uhdm && s=$((s+1)) || bad="$bad $c"; done
    echo "$v $m vs-$REF $s/$t; differing:$bad"
  done
done
