#!/usr/bin/env python3
"""cov583.py <tab583 output> : coverage of the law on the value axis, per
listing row (the member `width`'s element of DER in one listing of one cell).

  shows      golden's element carries a reference the base binary's lacks
  reproduced the pass's element equals golden's (kind, location, reference)
  wrong      the pass changed the element and it is not golden's
"""
import re, sys


def key(o):
    o = o.replace('T:', '')
    m = re.match(r'(\w+)@([\d:-]+)(=[^{(]*)?(\{ts:([^}]*)\})?', o)
    if not m:
        return o[:30]
    kind, loc, _v, _t, ts = m.groups()
    return (kind, loc, ts or '')


shows = rep = wrong = changed = 0
for ln in open(sys.argv[1]):
    m = re.match(r'(\S+) (.*?) \| (\w+)\s+BASE g:(.*?) p:(.*?) \| DER g:(.*?) p:(.*?) l:(.*)$', ln.rstrip())
    if not m:
        continue
    n, leaf, lst, gb, pb, gd, pd, ld = m.groups()
    G, P, L = key(gd), key(pd), key(ld)
    if P != L:
        changed += 1
        if L != G:
            wrong += 1
            print('WRONG', n, lst, leaf, gd, '|', ld)
    if isinstance(G, tuple) and G[2] and G != P:
        shows += 1
        if L == G:
            rep += 1
print(f'rows changed={changed} wrong={wrong}; golden shows a reference the base lacks: {shows}, reproduced {rep}')
