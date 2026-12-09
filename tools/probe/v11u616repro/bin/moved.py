#!/usr/bin/env python3
# moved.py g.d c.d n.d: for every top line of a hunk where ours (n) differs from pristine (c),
# find the enclosing *_var block in n and compare it (as a multiset of identical blocks) against golden.
import sys, difflib, re
g, c, n = (open(f).read().split('\n') for f in sys.argv[1:4])
def block(L, i):
    l = L[i]; ind = len(l) - len(l.lstrip()); b = [l]
    j = i + 1
    while j < len(L):
        m = L[j]
        if len(m) - len(m.lstrip()) <= ind: break
        b.append(m); j += 1
    return '\n'.join(b)
def index(L):
    d = {}
    for i, l in enumerate(L):
        if re.match(r'^ *\\_[a-z_]+_var: \(', l):
            d.setdefault(l, []).append(block(L, i))
    return d
keys=set()

import subprocess
out = subprocess.run(['diff', sys.argv[2], sys.argv[3]], capture_output=True, text=True).stdout
heads = set()
for l in out.split('\n'):
    m = re.match(r'^\d+(?:,\d+)?([acd])(\d+)', l)
    if not m: continue
    j = int(m.group(2)) - 1
    # walk up to the nearest *_var line at or before j1
    k = min(j, len(n) - 1)
    while k >= 0 and not re.match(r'^ *\\_[a-z_]+_var: \(', n[k]): k -= 1
    if k >= 0: heads.add(k); keys.add(n[k])
gi={}
for i,l in enumerate(g):
    if l in keys: gi.setdefault(l,[]).append(block(g,i))
ok = bad = 0
for k in sorted(heads):
    b = block(n, k); key = n[k]
    same = b in gi.get(key, [])
    ok += same; bad += (not same)
    print(('EQ  ' if same else 'DIFF'), key.strip())
print(f'moved var blocks: {len(heads)}  equal-to-golden: {ok}  not: {bad}')
