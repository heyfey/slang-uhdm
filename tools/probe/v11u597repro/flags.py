# flags.py: per expanded variable object (type, name), counts of vpiAutomatic 0/1.
import sys, re, collections
VT = lambda t: t.endswith('_var') or t in ('named_event',)
def objs(path):
    out = []
    last_at = {}   # indent -> object record
    for ln in open(path, errors='replace'):
        ln = ln.rstrip('\n')
        m = re.match(r'^( *)\\_(\w+): ?(.*)$', ln)
        if m:
            ind = len(m.group(1)); typ = m.group(2)
            rec = [typ, re.sub(r', line:.*$', '', m.group(3)), 0, False]
            last_at[ind] = rec
            for k in [k for k in last_at if k > ind]: del last_at[k]
            out.append(rec)
            continue
        m = re.match(r'^( *)\|(\w+)', ln)
        if m:
            ind = len(m.group(1)); o = last_at.get(ind - 2)
            if o is not None:
                o[3] = True
                if m.group(2) == 'vpiAutomatic' and ln.strip().endswith(':1'): o[2] = 1
    c = collections.Counter()
    for t, n, a, exp in out:
        if exp and VT(t): c[(t, n, a)] += 1
    return c
def cmp(g, o):
    """return (added, missing): objects ours flags 1 more than golden / golden flags 1 more than ours"""
    keys = set(k[:2] for k in g) | set(k[:2] for k in o)
    add, miss = [], []
    for k in sorted(keys):
        g1 = g.get(k + (1,), 0); o1 = o.get(k + (1,), 0)
        if o1 > g1: add.append(f"{k[0]} {k[1]} +{o1-g1}")
        if g1 > o1: miss.append(f"{k[0]} {k[1]} -{g1-o1}")
    return add, miss
if __name__ == '__main__':
    import os
    # usage: flags.py <celldir>... ; tags p (pristine) l (law) [v]
    tags = os.environ.get('TAGS', 'p l').split()
    for d in sys.argv[1:]:
        gpath = os.path.join(d, 'g.dump')
        if not os.path.exists(gpath) or os.path.getsize(gpath) == 0:
            print(f"{d}: NO_GOLDEN"); continue
        g = objs(gpath); gflag = sum(v for k, v in g.items() if k[2] == 1)
        row = [os.path.relpath(d), f"g1={gflag}"]
        for t in tags:
            o = objs(os.path.join(d, t + '.dump'))
            add, miss = cmp(g, o)
            rc = open(os.path.join(d, t + '.cmprc')).read().strip() if os.path.exists(os.path.join(d, t+'.cmprc')) else '?'
            dm = 'DM' if open(gpath).read() == open(os.path.join(d, t + '.dump')).read() else 'DD'
            row.append(f"{t}:{dm}/cmp{rc} add[{'; '.join(add)}] miss[{'; '.join(miss)}]")
        print(' | '.join(row))
