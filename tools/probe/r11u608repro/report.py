#!/usr/bin/env python3
# report.py <rows.tsv> <md5.txt>: per setting, rows with >1 md5 within the setting; and rows whose md5 differs across settings.
import sys, collections
rows = [l.split('\t')[0] for l in open(sys.argv[1])]
d = collections.defaultdict(lambda: collections.defaultdict(set))
allm = collections.defaultdict(set)
for l in open(sys.argv[2]):
    p = l.split()
    s, r, n = p[0], p[1], int(p[2]); m = p[3] if len(p) > 3 else 'NONE'
    d[s][n].add(m); allm[n].add(m)
for s in d:
    bad = [rows[n-1] for n, ms in d[s].items() if len(ms) > 1]
    print(f'{s}: rows={len(d[s])} multi_md5={len(bad)}', ' '.join(bad[:20]))
bad = [rows[n-1] for n, ms in allm.items() if len(ms) > 1]
print(f'ACROSS all settings: multi_md5={len(bad)}')
for b in bad: print('  ', b)
