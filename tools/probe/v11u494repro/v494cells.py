import re,collections,glob,os,sys
pat=re.compile(r'^(\s*)\\_(\w+): \(([^)]*)\), line:(\d+:\d+)')
def scan(fn):
    L=open(fn).read().split('\n'); res=collections.defaultdict(list)
    for i,l in enumerate(L):
        m=pat.match(l)
        if not m or not (m.group(2).endswith('_var') or m.group(2)=='ref_var'): continue
        ind=len(m.group(1)); auto=None; has=False
        for j in range(i+1,len(L)):
            l2=L[j]; s=len(l2)-len(l2.lstrip())
            if l2.strip()=='' or s<=ind: break
            if s==ind+2 and l2.lstrip().startswith('|vpi'):
                has=True
                if l2.strip()=='|vpiAutomatic:1': auto=1
        if has: res[(m.group(2),m.group(3),m.group(4))].append(auto or 0)
    return res
T=collections.Counter(); ex=collections.defaultdict(list)
for d in sorted(glob.glob(sys.argv[1]+'/*')):
    if not os.path.exists(d+'/pat.dump'): continue
    g,p,o=scan(d+'/g.dump'),scan(d+'/pri.dump'),scan(d+'/pat.dump')
    for k in g:
        if k not in p or k not in o: continue
        if '.' not in k[1] and '::' not in k[1]: continue
        pr = 'R' if sorted(p[k])==sorted(g[k]) else 'W'
        pa = 'R' if sorted(o[k])==sorted(g[k]) else 'W'
        T[pr+pa]+=1
        if pr+pa!='RR' : ex[pr+pa].append((os.path.basename(d),k[1],g[k],p[k],o[k]))
print(dict(T))
for c in ('RW','WW'):
    for e in ex[c]: print(c,e)
