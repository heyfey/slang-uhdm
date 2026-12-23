#!/usr/bin/env python3
"""adds.py <case work dir>... : for each grid.sh work dir, lines of the golden-vs-ours
dump diff that the patched binary (o2) has and the pristine (o1) has not (NEW), and
those pristine has and patched has not (FIXED). Each diff line is kept with its sign."""
import subprocess, sys
def d(a, b):
    r = subprocess.run(['diff', a, b], capture_output=True, text=True).stdout.splitlines()
    out = {}
    for l in r:
        if l[:1] in '<>':
            out[l] = out.get(l, 0) + 1
    return out
for w in [a for a in sys.argv[1:] if not a.startswith('o')]:
    try:
        p = d(w + '/g.dump', w + '/o1.dump'); q = d(w + '/g.dump', w + '/' + (sys.argv[1] if sys.argv[1].startswith('o') else 'o2') + '.dump')
    except Exception as e:
        print(w, 'ERR', e); continue
    new = [l for l in q if q[l] > p.get(l, 0)]
    fixed = [l for l in p if p[l] > q.get(l, 0)]
    print(f"{w.rsplit('/',1)[-1]} diff_pristine={sum(p.values())} diff_patched={sum(q.values())} new={len(new)} fixed={len(fixed)}")
    for l in new[:12]:
        print('   NEW', l[:160])
