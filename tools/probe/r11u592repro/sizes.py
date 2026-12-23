#!/usr/bin/env python3
"""sizes.py <golden.dump> <ours.dump> [<third.dump>] — every constant of a
uhdm-dump (the weaklyReferenced tail excluded) as (listing, parent kind, span,
value, size); prints the constants whose (value, size) multiset differs
between the dumps at the same (listing, parent, span).  With a third dump
(another binary of ours) prints both of ours.  Direction: golden first."""
import re
import sys
from collections import Counter, defaultdict

HDR = re.compile(r'^(\s*)\\_constant: .*?(line:\d+:\d+, endln:\d+:\d+)?$')
VAL = re.compile(r'^\|(UINT|INT|REAL|BIN|HEX|OCT|DEC|STRING|SCAL):')


def consts(path):
    out = defaultdict(Counter)
    lst = '?'
    lines = open(path, errors='replace').read().split('\n')
    i = 0
    while i < len(lines):
        ln = lines[i]
        if ln.startswith('\\_weaklyReferenced'):
            break
        if ln.startswith('|uhdm'):
            lst = ln[5:].rstrip(':')
        m = HDR.match(ln)
        if m and i > 0 and not lines[i - 1].strip().startswith('|vpiParent'):
            ind = len(m.group(1)) + 2
            span = m.group(2) or 'nospan'
            parent, size, val = '?', '?', '?'
            j = i + 1
            while j < len(lines):
                l2 = lines[j]
                if len(l2) - len(l2.lstrip()) < ind or not l2.strip():
                    break
                s = l2.strip()
                if len(l2) - len(l2.lstrip()) == ind:
                    if s.startswith('|vpiParent:') and j + 1 < len(lines):
                        parent = lines[j + 1].strip().split(':')[0].lstrip('\\_')
                    elif s.startswith('|vpiSize:'):
                        size = s[9:]
                    elif VAL.match(s):
                        val = s[1:]
                j += 1
            out[(lst, parent, span)][(val, size)] += 1
        i += 1
    return out


def main():
    ds = [consts(p) for p in sys.argv[1:]]
    keys = sorted(set().union(*[set(d) for d in ds]))
    for k in keys:
        vs = [d.get(k, Counter()) for d in ds]
        if all(v == vs[0] for v in vs[1:]):
            continue
        print(' '.join(k), '|', ' || '.join(
            ','.join(f'{a}/{b}' + (f'x{n}' if n > 1 else '') for (a, b), n in sorted(v.items())) or '-'
            for v in vs))


if __name__ == '__main__':
    main()
