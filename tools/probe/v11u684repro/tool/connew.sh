#!/bin/bash
# connew.sh <cell dir>...: constants (value, size, parent chain, ref name, actual) the
# patched database holds more often than golden and the pristine both.
T=$(dirname "$0")/cons
for d in "$@"; do
  for x in g p n; do "$T" "$d/$x.uhdm" 0 0 | sed -E 's/\(work@[^)]*\)//g' | sort | uniq -c | awk '{c=$1; $1=""; print substr($0,2) "\t" c}' > "$d/$x.cons"; done
  python3 - "$d" <<'PY'
import sys
d=sys.argv[1]
def rd(x):
    m={}
    for l in open(f"{d}/{x}.cons"):
        k,c=l.rstrip("\n").rsplit("\t",1); m[k]=int(c)
    return m
g,p,n=rd("g"),rd("p"),rd("n")
bad=[(k,c) for k,c in n.items() if c>g.get(k,0) and c>p.get(k,0)]
print(f"{d.split('/')[-1]} connew={len(bad)}")
for k,c in bad: print(f"   NEW n{c} g{g.get(k,0)} p{p.get(k,0)} {k}")
PY
done
