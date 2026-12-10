#!/usr/bin/env python3
# idcount.py <out dir>...: for every cell directory holding g.uhdm (golden), p.uhdm (base) and
# n.uhdm (patched), the summed excess over golden of all objects per key (kind name line ^parent)
# for base and patched (RISE when patched exceeds base), and every key where patched holds more
# objects than both golden and base (NEW).  IDLIST names the object lister (one object a line,
# '<n> <kind> <name> <line> ^<parent kind> ...').
import sys, subprocess, collections, os, glob
IL = os.environ['IDLIST']
def keys(f):
    if not os.path.exists(f):
        return None
    c = collections.Counter()
    for l in subprocess.run([IL, f], capture_output=True, text=True).stdout.splitlines():
        p = l.split(' ', 1)
        if len(p) == 2:
            c[p[1]] += 1
    return c
tb = tp = 0
for d in sys.argv[1:]:
    for w in sorted(glob.glob(d + '/*/')):
        g, b, p = (keys(w + x) for x in ('g.uhdm', 'p.uhdm', 'n.uhdm'))
        name = os.path.basename(w[:-1])
        if g is None or b is None or p is None:
            print(name, 'MISSING')
            continue
        eb = sum(max(0, n - g.get(k, 0)) for k, n in b.items())
        ep = sum(max(0, n - g.get(k, 0)) for k, n in p.items())
        tb += eb
        tp += ep
        new = [f"NEW {n - max(g.get(k, 0), b.get(k, 0))} {k}" for k, n in sorted(p.items())
               if n > max(g.get(k, 0), b.get(k, 0))]
        print(name, 'excess base', eb, 'patched', ep, 'RISE' if ep > eb else '', 'new', len(new))
        for x in new:
            print('   ', x)
print('TOTAL excess base', tb, 'patched', tp)
