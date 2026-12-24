#!/usr/bin/env python3
"""cmpc.py CELLDIR [all]: constants of g.dump / p.dump / n.dump joined by
(section, chain, line:col, occurrence).  Prints the rows where the three are
not all equal (or every row with 'all'), marking
  FIX  base wrong, patched right      BRK  base right, patched wrong
  RES  both wrong, patched == base    MOV  both wrong, patched != base."""
import os
import subprocess
import sys
from collections import defaultdict

d = sys.argv[1]
here = os.path.dirname(os.path.abspath(__file__))


def load(f):
    p = os.path.join(d, f)
    if not os.path.exists(p):
        return {}
    out = subprocess.run([sys.executable, os.path.join(here, 'consts.py'), p], capture_output=True, text=True).stdout
    occ = defaultdict(int)
    res = {}
    for ln in out.splitlines():
        key, val = ln.split(' | ', 1)
        occ[key] += 1
        res[(key, occ[key])] = val
    return res


g, p, n = load('g.dump'), load('p.dump'), load('n.dump')
keys = list(dict.fromkeys(list(g) + list(p) + list(n)))
cnt = defaultdict(int)
for k in keys:
    a, b, c = g.get(k, 'ABSENT'), p.get(k, 'ABSENT'), n.get(k, 'ABSENT')
    if a == b == c:
        tag = 'OK '
    elif b != a and c == a:
        tag = 'FIX'
    elif b == a and c != a:
        tag = 'BRK'
    elif b == c:
        tag = 'RES'
    else:
        tag = 'MOV'
    cnt[tag] += 1
    if tag != 'OK ' or (len(sys.argv) > 2):
        sec = k[0].split(' ')[0].replace('uhdm', '')
        print(f"  {tag} {sec} {k[0].split(' ',1)[1]}\n      g: {a}\n      p: {b}\n      n: {c}")
print('  SUMMARY ' + ' '.join(f'{t.strip()}={v}' for t, v in sorted(cnt.items())))
