#!/usr/bin/env bash
# summ.sh <cell dir>... : the law's added refs not in golden, and golden refs missing in patched, with the decompile (val=) dropped
export LC_ALL=C
for d in "$@"; do
  n=$(basename $d)
  s() { sed 's/ val=[^|]*|/ |/' "$1" | sort; }
  add=$(comm -13 <(s $d/pri.ty) <(s $d/pat.ty) | comm -23 - <(s $d/g.ty))
  mis=$(comm -23 <(s $d/g.ty) <(s $d/pat.ty))
  [ -z "$add$mis" ] && { echo "$n: clean"; continue; }
  echo "$n:"; [ -n "$add" ] && echo "$add" | sed 's/^/   ADDED-NOT-GOLDEN /' | cut -c1-260
  [ -n "$mis" ] && echo "$mis" | sed 's/^/   GOLDEN-MISSING  /' | cut -c1-260
done
