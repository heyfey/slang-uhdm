import sys,re,collections
def norm(l): return re.sub(r'file:[^,]*, ','',re.sub(r'id:\d+, ','',l)).strip()
def cnt(p): return collections.Counter(norm(l) for l in open(p))
d=sys.argv[1]; g,p,q=cnt(d+'/g.dump'),cnt(d+'/p.dump'),cnt(d+'/q.dump')
worse=[];better=0
for k in set(p)|set(q):
    if p[k]==q[k]: continue
    if abs(q[k]-g[k])>abs(p[k]-g[k]): worse.append((k,g[k],p[k],q[k]))
    elif abs(q[k]-g[k])<abs(p[k]-g[k]): better+=1
print('LINES',d,'better=%d worse=%d'%(better,len(worse)))
for w in worse: print('   WORSE g=%d p=%d q=%d  %s'%(w[1],w[2],w[3],w[0]))
