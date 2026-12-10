#!/usr/bin/env python3
"""newkeys.py <cell dir> [R|U|all]: keys the patched db has more of than golden and pristine; and keys golden has that patched lacks (MISS) but pristine had."""
import sys, collections, os
w = sys.argv[1]; st = sys.argv[2] if len(sys.argv) > 2 else 'R'
def k(b):
    c = collections.Counter()
    for l in open(os.path.join(w, b + '.keys')):
        s, key = l.rstrip('\n').split('\t', 1)
        if st == 'all' or s == st:
            c[key] += 1
    return c
g, p, n = k('g'), k('p'), k('n')
for x, v in sorted(n.items()):
    m = max(g.get(x, 0), p.get(x, 0))
    if v > m:
        print('NEW', v - m, x.strip(), '| g', g.get(x, 0), 'p', p.get(x, 0))
