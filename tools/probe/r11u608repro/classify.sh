#!/bin/bash
# classify.sh <scanroot> <rowno>: compare the distinct databases of a varying row (kept under <scanroot>/w/<rowno>):
# SYMBOLS (dump and object list identical: only the symbol table order), IDS (dump identical, creation order differs),
# WEAKORDER (dump differs only in the order of weakly referenced objects), CONTENT (the dump differs)
root=$1; n=$2; H=$(dirname "$(readlink -f "$0")")
D=${UHDM_DUMP:?}; IDL=${IDLIST:?}
d=$root/w/$n; ref=""; cls=SAME
while IFS= read -r f; do
  $D "$f" | tail -n +2 > "$f.dump"; $IDL "$f" > "$f.ids"
  if [ -z "$ref" ]; then ref=$f; continue; fi
  if cmp -s "$ref.dump" "$f.dump"; then
    if cmp -s "$ref.ids" "$f.ids"; then c=SYMBOLS; else c=IDS; fi
  elif cmp -s <(python3 $H/blocks.py "$ref.dump") <(python3 $H/blocks.py "$f.dump"); then c=WEAKORDER
  else c=CONTENT; fi
  case "$cls:$c" in SAME:*|SYMBOLS:IDS|SYMBOLS:WEAKORDER|SYMBOLS:CONTENT|IDS:WEAKORDER|IDS:CONTENT|WEAKORDER:CONTENT) cls=$c;; esac
done < <(md5sum $d/*.uhdm | sort -u -k1,1 | sed -E 's/^[0-9a-f]+  //')
echo "$n $cls"
