#!/usr/bin/env python3
"""ipar.py <cell dir>...: parent kind of every REACHED operation whose parent is a bit_select or a
hier_path (the law's operator indexes), golden vs patched vs pristine, counted."""
import sys, collections, os
def rd(w, b):
    c = collections.Counter()
    p = os.path.join(w, b + '.ow')
    if not os.path.exists(p):
        return c
    for l in open(p):
        f = l.split()
        if f[0] != 'R' or f[2] != 'operation':
            continue
        # R id kind 'name' line:col ^pid pkind 'pname'
        i = l.index('^')
        rest = l[i + 1:].split()
        if len(rest) >= 2 and rest[1] in ('bit_select', 'hier_path'):
            c[rest[1]] += 1
    return c
for w in sys.argv[1:]:
    g, p, n = rd(w, 'g'), rd(w, 'p'), rd(w, 'n')
    fmt = lambda c: ','.join(f'{k}:{v}' for k, v in sorted(c.items())) or '-'
    print(os.path.basename(w.rstrip('/')), 'SAME' if g == n else 'DIFF', 'G=' + fmt(g), 'N=' + fmt(n), 'P=' + fmt(p))
