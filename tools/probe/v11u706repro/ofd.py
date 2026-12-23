#!/usr/bin/env python3
"""ofd.py <cell dir>...: order-free distance golden->base and golden->patched
(multiset of dump lines, id:N normalised, indentation stripped)."""
import sys, re, collections
def ms(p):
    return collections.Counter(re.sub(r'id:\d+', 'id', l).strip() for l in open(p, errors='replace'))
for d in sys.argv[1:]:
    g, p, n = (ms(d + '/' + x + '.dump') for x in 'gpn')
    dist = lambda a, b: sum(((a - b) + (b - a)).values())
    print('%s ofd=%d->%d' % (d.rstrip('/').split('/')[-1], dist(g, p), dist(g, n)))
