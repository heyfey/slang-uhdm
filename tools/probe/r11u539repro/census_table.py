#!/usr/bin/env python3
"""census_table.py ROWS.json [OLD_CENSUS.md]: the ranked cluster table of census510.py rows (markdown).
Causes are carried over from pass 510's census by identical head key."""
import json, sys, collections, re
rows = json.load(open(sys.argv[1]))
cause = {}
if len(sys.argv) > 2:
    for l in open(sys.argv[2]):
        f = [x.strip().replace('\x00', '|') for x in l.replace('\\|', '\x00').split('|')]
        if len(f) > 10 and f[1].isdigit():
            cause[(f[2], f[3], f[4].strip('`'), f[5])] = f[10]
c = collections.defaultdict(list)
for r in rows:
    c[tuple(r[4:8])].append(r)
print('| rank | LHS kind | RHS kind | first differing field | side | rows | tests | surelog / uhdm2rtlil | examples | likely Surelog v1.88 cause (pass 510) |')
print('|---|---|---|---|---|---|---|---|---|---|')
for i, (k, v) in enumerate(sorted(c.items(), key=lambda kv: (-len(kv[1]), kv[0])), 1):
    tests = sorted({x[2] for x in v}, key=str.lower)
    sl = sum(1 for x in v if x[0] == 'surelog')
    fld = k[2].replace('|', '\\|')
    print(f'| {i} | {k[0]} | {k[1]} | `{fld}` | {k[3]} | {len(v)} | {len(tests)} | {sl} / {len(v)-sl} | '
          f'{", ".join(tests[:3])} | {cause.get(k, "")} |')
