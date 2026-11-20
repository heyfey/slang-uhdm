import sys,re,collections
# usage: autoflags.py golden.dump ours.dump [all] -> per variable (kind, name, loc): vpiAutomatic multiset per side
pat=re.compile(r'^(\s*)\\_(\w+): \(([^)]*)\), line:(\d+:\d+)')
def scan(fn):
    L=open(fn).read().split('\n'); res=collections.defaultdict(list)
    for i,l in enumerate(L):
        m=pat.match(l)
        if not m or not (m.group(2).endswith('_var') or m.group(2)=='ref_var'): continue
        ind=len(m.group(1)); auto=None; has=False
        for j in range(i+1,len(L)):
            l2=L[j]; s=len(l2)-len(l2.lstrip())
            if l2.strip()=='' : break
            if s<=ind+1 and not l2.lstrip().startswith('|'): break
            if s<=ind: break
            if s==ind+2 and l2.lstrip().startswith('|vpi'):
                has=True
                if l2.strip()=='|vpiAutomatic:1': auto=1
        if not has: continue  # bare reference
        res[(m.group(2),m.group(3),m.group(4))].append(auto or 0)
    return res
g=scan(sys.argv[1]); o=scan(sys.argv[2])
for k in sorted(set(g)|set(o)):
    gv=g.get(k,[]); ov=o.get(k,[])
    tag='SAME' if sorted(gv)==sorted(ov) else 'DIFF'
    if len(sys.argv)>3 or tag=='DIFF': print(tag,k,'golden',gv,'ours',ov)
