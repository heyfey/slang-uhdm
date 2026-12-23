#!/usr/bin/env python3
# blocks.py <dump>: the dump with uhdm ids dropped, the design tree as is and the weakly referenced top-level blocks sorted (an order-free form)
import sys, re
lines = open(sys.argv[1]).read().splitlines()[1:]
head, blocks, cur = [], [], None
for l in lines:
    if l.startswith('\\_weaklyReferenced'):
        cur = []; continue
    if cur is None:
        head.append(l); continue
    if l.startswith('\\_') and cur:
        blocks.append('\n'.join(cur)); cur = []
    cur.append(l)
if cur: blocks.append('\n'.join(cur))
print('\n'.join(head)); print('\n====\n'.join(sorted(blocks)))
