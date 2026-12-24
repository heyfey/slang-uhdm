#!/usr/bin/env python3
"""tab.py OUTDIR/MODE [filter-substring] [secfilter]: per cell the constants
under a param_assign (or every constant with 'allc') g / p / n compactly."""
import os
import subprocess
import sys
from collections import defaultdict

base = sys.argv[1]
flt = sys.argv[2] if len(sys.argv) > 2 else 'param_assign'
here = os.path.dirname(os.path.abspath(__file__))


def short(v):
    if v == 'ABSENT':
        return 'ABSENT'
    f = dict(x.split('=', 1) for x in v.split(' '))
    return f"{f['dec']}/{f['size']}/{f['val']}/{f['ct']}"


def load(p):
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


for cell in sorted(os.listdir(base)):
    d = os.path.join(base, cell)
    g, p, n = (load(os.path.join(d, f + '.dump')) for f in 'gpn')
    rows = []
    for k in dict.fromkeys(list(g) + list(p) + list(n)):
        if flt not in k[0]:
            continue
        a, b, c = g.get(k, 'ABSENT'), p.get(k, 'ABSENT'), n.get(k, 'ABSENT')
        tag = 'OK' if a == b == c else 'FIX' if (b != a and c == a) else 'BRK' if (b == a) else 'RES' if b == c else 'MOV'
        sec = 'T' if 'topModules' in k[0] else 'A'
        rows.append(f"{sec}:{tag} g={short(a)} p={'=g' if b == a else short(b)} n={'=g' if c == a else ('=p' if c == b else short(c))}")
    print(cell.replace('cases_', ''), ' || '.join(rows))
