#!/bin/bash
# ctxrun.sh <cell> <base-binary> <patched-binary>: verdicts against golden, the
# objects the patched db holds that neither golden nor the base holds (new=),
# and whether the patched db moved from the base.  IDLIST names the object
# lister (kind, name, line, parent kind per object; see idnew.py).
B=$(cd "$(dirname "$(readlink -f "$0")")" && pwd); c=${1%/}
r=$($B/cell.sh $c base=$2 ver=$3)
if [ -f $c/golden.uhdm ] && [ -f $c/ver.uhdm ] && [ -f $c/base.uhdm ]; then
  nn=$(python3 $B/idnew.py $c/golden.uhdm $c/base.uhdm $c/ver.uhdm | tee $c/new.txt | wc -l)
  same=$(cmp -s $c/base.uhdm $c/ver.uhdm && echo same || echo moved)
else nn=-; same=-; fi
echo "$r new=$nn $same"
