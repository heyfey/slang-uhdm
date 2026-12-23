import sys,re,os,collections
def ind(l): return len(l)-len(l.lstrip(' '))
def norm(l): return re.sub(r'file:[^,]*, ','',re.sub(r'id:\d+, ','',l)).rstrip()
def rhs_blocks(path):
    L=open(path).read().split('\n'); out=collections.defaultdict(set)
    for i,l in enumerate(L):
        if not l.lstrip().startswith('\\_param_assign:'): continue
        k=ind(l); j=i+1; blk=[]
        while j<len(L) and ind(L[j])>k:
            blk.append(L[j]); j+=1
        # parent
        par=None
        for a,b in enumerate(blk):
            if b.strip()=='|vpiParent:' and ind(b)==k+2: par=blk[a+1]; break
        if not par or '\\_interface_inst:' not in par: continue
        m=re.search(r'\((work@[^)]*)\)',par); inst=m.group(1) if m else '?'
        lhs=None; r0=None
        for a,b in enumerate(blk):
            if b.strip()=='|vpiLhs:' and ind(b)==k+2: 
                m=re.search(r'\(([^)]*)\)',blk[a+1]); lhs=m.group(1).split('.')[-1] if m else '?'
            if b.strip()=='|vpiRhs:' and ind(b)==k+2: r0=a
        if r0 is None: continue
        rb=[blk[r0+1]]; a=r0+2
        while a<len(blk) and ind(blk[a])>ind(blk[r0+1]): rb.append(blk[a]); a+=1
        b0=ind(rb[0]); out[(inst,lhs)].add('\n'.join(norm(x[b0:]) for x in rb))
    return out
d=sys.argv[1]
G=rhs_blocks(d+'/g.dump') if os.path.exists(d+'/g.dump') else {}
if not os.path.exists(d+'/q.dump'): print('SUMMARY',os.path.basename(d.rstrip('/')),'NODUMP'); sys.exit()
P=rhs_blocks(d+'/p.dump'); Q=rhs_blocks(d+'/q.dump')
verbose=len(sys.argv)>2
res=[]
for key in sorted(set(G)|set(P)|set(Q)):
    g,p,q=G.get(key),P.get(key),Q.get(key)
    if p==q and not verbose: 
        res.append(('same', key, g==p)); continue
    pr = 'R' if p==g else 'W'; qr='R' if q==g else 'W'
    cls={'WR':'WORKS','WW':'RESIDUE','RR':'ok','RW':'BREAK'}[pr+qr]
    res.append((cls,key,None))
    if verbose or cls in('BREAK','RESIDUE'):
        print('==',cls,key)
        for nm,s in (('G',g),('P',p),('Q',q)):
            for t in sorted(s or []): print(' ',nm,'|'+t.replace('\n','\n     '))
summ=collections.Counter(r[0] for r in res if r[0]!='same')
unm=sum(1 for r in res if r[0]=='same' and r[2] is False)
for r in res:
    if r[0]=='same' and r[2] is False and r[1][0].count('.')==1 and not verbose:
        print('UNMOVED_WRONG',r[1], 'G:',[t.split(chr(10))[0] for t in G.get(r[1],[])], 'P:',[t.split(chr(10))[0] for t in P.get(r[1],[])])
print('SUMMARY',os.path.basename(d.rstrip('/')),dict(summ),'unmoved_wrong=%d'%unm)
