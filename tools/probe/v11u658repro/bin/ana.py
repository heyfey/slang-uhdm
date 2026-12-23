#!/usr/bin/env python3
# ana.py <cell dir>...: per cell (g.uhdm golden, p.uhdm base, n.uhdm patched)
# totals g/p/n, excess beyond golden p/n (sum over keys of max(0, cnt - golden)),
# keys where n > max(g, p) (NEW), unreached totals p/n, new unreached keys
# (n > p per key) and reached excess beyond golden p/n.
import sys, subprocess, collections, os
IL = os.environ['IDLIST']  # the object lister (kind name line ^parent per object)
UR = os.environ['UNREACH']  # the lister of objects a listener walk from the designs does not reach


def keys(tool, f):
    c = collections.Counter()
    out = subprocess.run([tool, f], capture_output=True, text=True).stdout
    for l in out.splitlines():
        p = l.split(' ', 1)
        if len(p) == 2:
            c[p[1]] += 1
    return c


def exc(a, g):
    return sum(max(0, n - g.get(k, 0)) for k, n in a.items())


bad = 0
for d in sys.argv[1:]:
    fs = [os.path.join(d, x + '.uhdm') for x in 'gpn']
    if not all(os.path.exists(f) for f in fs):
        print(f"{os.path.basename(d)} MISSING")
        continue
    g, p, n = (keys(IL, f) for f in fs)
    ug, up, un = keys(UR, fs[0]), keys(UR, fs[1]), keys(UR, fs[2])
    rg = g - ug
    rp = p - up
    rn = n - un
    new = [(k, c - max(g.get(k, 0), p.get(k, 0))) for k, c in n.items()
           if c > max(g.get(k, 0), p.get(k, 0))]
    newu = [(k, c - up.get(k, 0)) for k, c in un.items() if c > up.get(k, 0)]
    ep, en = exc(p, g), exc(n, g)
    rep, ren = exc(rp, rg), exc(rn, rg)
    flag = ''
    if en > ep or new or newu or ren > rep:
        flag = ' !!'
        bad += 1
    print(f"{os.path.basename(d)} tot g={sum(g.values())} p={sum(p.values())} "
          f"n={sum(n.values())} exc p={ep} n={en} unr p={sum(up.values())} "
          f"n={sum(un.values())} rexc p={rep} n={ren} new={len(new)} newunr={len(newu)}{flag}")
    for k, c in new:
        print(f"    NEW {c} {k}")
    for k, c in newu:
        print(f"    NEWUNR {c} {k}")
print(f"flagged={bad}")
