#!/usr/bin/env python3
# instdiff.py <golden.tsinst> <ours.tsinst>: count of typespec (kind,name,line,parent,alias) keys
# whose vpiInstance multiset differs from golden's: the size of the multiset difference of
# full lines (id stripped) on each side, plus the lines themselves with -v.
import sys, collections
def rd(p):
    c = collections.Counter()
    for l in open(p, errors='replace'):
        l = l.rstrip('\n')
        c[l.split(' ', 1)[1] if ' ' in l else l] += 1
    return c
g, o = rd(sys.argv[1]), rd(sys.argv[2])
dg, do = g - o, o - g
print('instdiff golden-only=%d ours-only=%d' % (sum(dg.values()), sum(do.values())))
if len(sys.argv) > 3:
    for k, n in sorted(dg.items()): print('  - %d %s' % (n, k))
    for k, n in sorted(do.items()): print('  + %d %s' % (n, k))
