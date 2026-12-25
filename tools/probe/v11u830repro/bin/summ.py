#!/usr/bin/env python3
# summ.py FILE...: per file, counts of pristine->patched classes, pf DIFF, bad rc.
import sys, re, collections
def cls(v):
    if v.startswith('STRICT_EQUAL'): return 'EQ'
    if v.startswith('CMP_FAIL'): return 'CF'
    return 'SN'
for f in sys.argv[1:]:
    c = collections.Counter(); bad = []
    for l in open(f):
        m = re.match(r'(\S+) P=\[(.*?)\] N=\[(.*?)\] pn=(\S+) pf=(\S+) rc=(\S+) dump=(\S+)', l)
        if not m:
            bad.append(l.strip()); continue
        n, p, q, pn, pf, rc, dp = m.groups()
        k = cls(p) + '>' + cls(q)
        c[k] += 1
        if pn == 'DIFF': c['moved'] += 1
        if pf == 'DIFF': bad.append(n + ' OFF-DIFF')
        if rc != '0,0,0': bad.append(n + ' rc=' + rc)
        if dp != '0,0,0': bad.append(n + ' dump=' + dp)
        for v in (p, q):
            if '|' in v and v.split('|')[1] not in ('0/0', '255', '0/1'):
                bad.append(n + ' cmprc ' + v)
        if cls(p) == 'EQ' and cls(q) != 'EQ': bad.append(n + ' BREAK')
    print(f.split('/')[-1], dict(sorted(c.items())), 'issues:', bad)
