#!/usr/bin/env python3
# dist.py <cell dir>...: multiset distance of reached object keys to golden, base vs ours, and law firing
# (reads <cell>/{g,b,o}.ow: the objwalk listing of golden, base and ours with the
# object id column dropped and the parent id reduced to "^")
import sys, collections
def load(f, flag):
    c = collections.Counter()
    for l in open(f):
        if l.startswith(flag): c[l[2:].strip()] += 1
    return c
for d in sys.argv[1:]:
    try:
        g, b, o = (load(f"{d}/{x}.ow", "R") for x in "gbo")
    except FileNotFoundError:
        print(d, "missing"); continue
    db = sum(((g - b) + (b - g)).values()); do = sum(((g - o) + (o - g)).values())
    ch = sum(((b - o) + (o - b)).values())
    print(f"{d.split('/')[-2]}/{d.split('/')[-1].replace('tools_probe_','').replace('_cases_','/')} dist(base)={db} dist(ours)={do} changed={ch}" + ("  WORSE" if do > db else ""))
