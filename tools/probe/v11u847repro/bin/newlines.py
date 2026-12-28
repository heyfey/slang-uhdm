#!/usr/bin/env python3
# newlines.py <cell dir>...: dump lines (with a context key of the previous field line)
# that golden-vs-patched shows on our side and golden-vs-base does not: what
# the pass writes that golden lacks.  Prints count and the lines (-v).
import sys, collections
def side(f):
    c = collections.Counter()
    for l in open(f, errors='replace'):
        if l.startswith('> '): c[l[2:].rstrip()] += 1
    return c
v = '-v' in sys.argv
for d in [a for a in sys.argv[1:] if a != '-v']:
    gp = side(d + '/gp.diff'); gn = side(d + '/gn.diff')
    new = gn - gp
    print(d.rstrip('/').split('/')[-1], sum(new.values()))
    if v:
        for k, n in new.items(): print('   ', n, k[:160])
