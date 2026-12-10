#!/usr/bin/env python3
# idcount.py <golden> <base> <patched>: all objects per key (kind name line ^parent kind name),
# undivided.  Prints one summary line
#   beyond_golden base=<n> patched=<n> NEW=<keys above both golden and base>
# then one line per key the patched database has more of than BOTH golden and base.
# IDLIST names the object lister (one line per object: '<n> <kind> <name> <line> ^<parent>').
import sys, subprocess, collections, os
IL = os.environ['IDLIST']
def keys(f):
    c = collections.Counter()
    for l in subprocess.run([IL, f], capture_output=True, text=True).stdout.splitlines():
        p = l.split(' ', 1)
        if len(p) == 2:
            c[p[1]] += 1
    return c
g, b, p = (keys(x) for x in sys.argv[1:4])
def beyond(x):
    return sum(max(0, n - g.get(k, 0)) for k, n in x.items())
new = [(k, n - max(g.get(k, 0), b.get(k, 0))) for k, n in sorted(p.items())
       if n > max(g.get(k, 0), b.get(k, 0))]
print(f"beyond_golden base={beyond(b)} patched={beyond(p)} NEW={len(new)}")
for k, d in new:
    print(f"  NEW {d} {k}")
