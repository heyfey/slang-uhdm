#!/usr/bin/env python3
# idnew.py <golden> <base> <patched>: object keys (kind name line ^parent) the patched db has more of than BOTH golden and base
import sys, subprocess, collections
import os
IL=os.environ['IDLIST']  # an object lister: one line per object, '<n> <kind> <name> <line> ^<parent kind> ...'
def keys(f):
    c=collections.Counter()
    for l in subprocess.run([IL,f],capture_output=True,text=True).stdout.splitlines():
        p=l.split(' ',1)
        if len(p)==2: c[p[1]]+=1
    return c
g,b,p=(keys(x) for x in sys.argv[1:4])
for k,n in sorted(p.items()):
    m=max(g.get(k,0),b.get(k,0))
    if n>m: print(f"NEW {n-m} {k}")
