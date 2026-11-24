#!/usr/bin/env python3
"""claims.py ROWS.json PATCH...: per census head, the passes 515-526 whose README / census text
names one of its tests (word boundary). Pass 527 works on sv-tests rows only."""
import json, sys, re, collections, os
rows = json.load(open(sys.argv[1]))
texts = {}
for n in range(515, 528):
    p = f'tools/probe/r11u{n}repro'
    t = ''.join(open(os.path.join(p, f)).read() for f in ('README.md', 'census.md') if os.path.exists(os.path.join(p, f)))
    if t: texts[n] = t
for pf in sys.argv[2:]:
    n = int(re.search(r'r11u(\d+)', pf).group(1)); t = []; f = False
    for l in open(pf):
        if l.startswith('+++ '): f = ('README.md' in l or 'census.md' in l)
        elif f and l.startswith('+'): t.append(l)
    texts[n] = texts.get(n, '') + ''.join(t)
def claim(test): return [n for n, t in sorted(texts.items()) if re.search(r'(?<![\w])' + re.escape(test) + r'(?![\w])', t)]
c = collections.defaultdict(list)
for r in rows: c[tuple(r[4:8])].append(r)
print('| rank | head | rows | tests | tests named by a pass 515-526 README / census (pass: tests) | unnamed tests |')
print('|---|---|---|---|---|---|')
for i, (k, v) in enumerate(sorted(c.items(), key=lambda kv: (-len(kv[1]), kv[0])), 1):
    tests = sorted({x[2] for x in v}, key=str.lower)
    by = collections.defaultdict(list); un = []
    for t in tests:
        cl = claim(t)
        for n in cl: by[n].append(t)
        if not cl: un.append(t)
    s = '; '.join(f'{n}: {len(ts)}' for n, ts in sorted(by.items()))
    print(f'| {i} | {k[0]} / {k[1]} / `{k[2].replace("|", chr(92) + "|")}` / {k[3]} | {len(v)} | {len(tests)} | {s} | {len(un)} |')
    if i >= 40: break
