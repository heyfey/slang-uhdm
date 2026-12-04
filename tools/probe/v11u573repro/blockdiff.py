#!/usr/bin/env python3
"""blockdiff.py <golden.dump> <pristine.dump> <patched.dump> — splits each
uhdm-dump text into blocks (a line at indent 0 or 2 that opens an object, with
everything under it) and compares the blocks as multisets: the golden blocks
the pristine dump holds and the patched does not (newly wrong) and the
reverse (newly right).  Order-free, so a reordered list is not a difference."""
import sys
from collections import Counter


def blocks(path):
    out, cur = [], None
    for ln in open(path, errors='replace'):
        ln = ln.rstrip('\n')
        ind = len(ln) - len(ln.lstrip(' '))
        if ind <= 2 and ln.lstrip().startswith(('\\_', '|')):
            if cur:
                out.append('\n'.join(cur))
            cur = [ln]
        elif cur is not None:
            cur.append(ln)
    if cur:
        out.append('\n'.join(cur))
    return Counter(out)


g, p, n = (blocks(a) for a in sys.argv[1:4])
mp, mn = g & p, g & n
newly_wrong = mp - mn
newly_right = mn - mp
print(f'golden_blocks={sum(g.values())} matched_pristine={sum(mp.values())} '
      f'matched_patched={sum(mn.values())} newly_wrong={sum(newly_wrong.values())} '
      f'newly_right={sum(newly_right.values())}')
for b in list(newly_wrong)[:int(sys.argv[4]) if len(sys.argv) > 4 else 5]:
    print('--- NEWLY WRONG golden block:')
    print('\n'.join(b.split('\n')[:25]))
