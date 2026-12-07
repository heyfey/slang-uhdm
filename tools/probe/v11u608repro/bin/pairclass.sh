#!/bin/bash
# pairclass.sh <rootA> <rootB> <relpath>: class of the pair of databases A/rel, B/rel:
# (file names under rootA / rootB compared as one ROOT)
# SAME | SYMBOLS | IDS | WEAKORDER | CONTENT | ONLYA | ONLYB
A=$1; B=$2; r=$3; H=$(dirname "$(readlink -f "$0")"); D=${UHDM_DUMP:?}; IDL=${IDLIST:?}
a=$A/$r; b=$B/$r
[ -f "$a" ] || { echo "ONLYB $r"; exit; }; [ -f "$b" ] || { echo "ONLYA $r"; exit; }
cmp -s "$a" "$b" && { echo "SAME $r"; exit; }
# the two roots' own paths (a harness that copies sources under its work
# directory writes them into the file names) are normalised to one token
t=$(mktemp -d); $D "$a" | tail -n +2 | sed "s#$A#ROOT#g" > $t/a; $D "$b" | tail -n +2 | sed "s#$B#ROOT#g" > $t/b
if cmp -s $t/a $t/b; then
  if cmp -s <($IDL "$a") <($IDL "$b"); then c=SYMBOLS; else c=IDS; fi
elif cmp -s <(python3 $H/../../r11u608repro/blocks.py $t/a) <(python3 $H/../../r11u608repro/blocks.py $t/b); then c=WEAKORDER
else c=CONTENT; fi
rm -rf $t; echo "$c $r"
