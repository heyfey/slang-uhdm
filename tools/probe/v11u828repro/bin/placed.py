#!/usr/bin/env python3
# placed.py <g.dump> <p.dump> <n.dump> [-v]: placed keys (kind name line:col +
# the chain of ancestors kind:name:line in the dump tree, file stripped),
# reached part only (the weaklyReferenced tail cut).  Prints
#   onlyG(base) onlyO(base) onlyG(pass) onlyO(pass) added past golden
# "past" = per key max(0, min(n-p, n-g)): an object the pass adds where golden
# holds no object of that key at that place.
import sys, re, collections
hdr = re.compile(r'^( *)\\_([A-Za-z_]+): ?(.*)$')
fld = re.compile(r'^( *)\|([A-Za-z]+):?(.*)$')
def keys(path):
    L = open(path, errors='replace').read().split('\n')
    st = []; out = collections.Counter(); sec = ''
    for i, l in enumerate(L):
        m = fld.match(l)
        if m:
            if len(m.group(1)) == 0: sec = m.group(2)
            continue
        m = hdr.match(l)
        if not m: continue
        ind = len(m.group(1)); kind = m.group(2); rest = m.group(3)
        if kind == 'weaklyReferenced': break
        nm = fld.match(L[i+1]) if i+1 < len(L) else None
        full = nm is not None and len(nm.group(1)) == ind + 2
        pm = fld.match(L[i-1]) if i > 0 else None
        if pm and pm.group(2) == 'vpiParent': full = False
        lm = re.search(r', line:(\d+:\d+)', rest)
        name = re.sub(r', (file|line|id):.*$', '', rest).strip()
        name = re.sub(r'file:\S*', '', name)
        while st and st[-1][0] >= ind: st.pop()
        if not full: continue
        me = '%s:%s:%s' % (kind, name, lm.group(1) if lm else '0:0')
        out[(sec,) + tuple(s[1] for s in st) + (me,)] += 1
        st.append((ind, me))
    return out
G = keys(sys.argv[1]); P = keys(sys.argv[2]); N = keys(sys.argv[3])
past = collections.Counter()
for k in N:
    a = N[k] - P[k]; b = N[k] - G[k]
    if a > 0 and b > 0: past[k] = min(a, b)
lost = collections.Counter()  # objects the pass removes that golden has
for k in P:
    a = P[k] - N[k]; b = G[k] - N[k]
    if a > 0 and b > 0: lost[k] = min(a, b)
def tot(c): return sum(c.values())
print('onlyG %d->%d onlyO %d->%d added_past_golden %d removed_golden_has %d' % (
    tot(G - P), tot(G - N), tot(P - G), tot(N - G), tot(past), tot(lost)))
if '-v' in sys.argv:
    for k, v in past.items(): print('PAST', v, ' / '.join(k))
    for k, v in lost.items(): print('LOST', v, ' / '.join(k))
