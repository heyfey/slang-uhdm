#!/usr/bin/env python3
"""census_md.py ROWS.json: ranked heads of census510 rows, each with its rows (name/mode)."""
import json, sys, collections
rows = json.load(open(sys.argv[1]))
c = collections.defaultdict(list)
for r in rows: c[tuple(r[4:8])].append(r)
st = collections.Counter(r[1] for r in rows)
print(f'rows: {len(rows)} ({dict(st)}); heads: {len(c)}\n')
print('| rank | LHS kind | RHS kind | first differing field | side | rows | tests | surelog / uhdm2rtlil | rows (stage:test/mode) |')
print('|---|---|---|---|---|---|---|---|---|')
for i, (k, v) in enumerate(sorted(c.items(), key=lambda kv: (-len(kv[1]), kv[0])), 1):
    tests = sorted({x[2] for x in v}, key=str.lower)
    sl = sum(1 for x in v if x[0] == 'surelog')
    fld = k[2].replace('|', '\\|')
    rl = ', '.join(f"{x[0][0]}:{x[2]}/{x[3][0]}" for x in sorted(v, key=lambda x: (x[2].lower(), x[3])))
    print(f'| {i} | {k[0]} | {k[1]} | `{fld}` | {k[3]} | {len(v)} | {len(tests)} | {sl} / {len(v)-sl} | {rl} |')
print('\n## STRICT_NOTEQUAL rows by strict column (field)\n')
sc = collections.Counter(r[6] for r in rows if r[1] == 'STRICT_NOTEQUAL')
for f, n in sc.most_common(): print(f'- `{f}`: {n}')
