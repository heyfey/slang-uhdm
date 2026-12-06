#!/usr/bin/env bash
# tab.sh <out> <name> <tag>...: per cell golden binding vs each tag's
for d in $1/*; do n=$(basename $d); g=$(python3 $(dirname $0)/rv.py $d/g.dump $2 | sed 's/[0-9]*:[0-9]*=//g;'); line="$(printf '%-26s G[%s]' $n "$g")"
  shift_tags=("${@:3}")
  for t in "${shift_tags[@]}"; do o=$(python3 $(dirname $0)/rv.py $d/$t.dump $2 | sed 's/[0-9]*:[0-9]*=//g;'); m=$([ "$g" = "$o" ] && echo ok || echo XX); line="$line $t[$o]$m $(cat $d/$t.verdict)"; done; echo "$line"; done
