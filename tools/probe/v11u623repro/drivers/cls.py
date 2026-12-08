#!/usr/bin/env python3
"""cls.py <outdir> [cell...]: per cell, the REACHABLE dump (before \\_weaklyReferenced) as a multiset of
lines in context (owner header chain of 3); base->patched changes toward/away golden; newkey = idlist
(kind,name,parentkind) in patched absent from golden and base."""
import sys, os, subprocess, collections, re
IDL=os.environ['IDLIST']  # the object lister (kind name line:col ^parent)
def idk(u):
    out=subprocess.run([IDL,u],capture_output=True,text=True,errors='replace').stdout
    k=set()
    for l in out.splitlines():
        m=re.match(r"\d+ (\S+) '([^']*)' \S+ \^(\S+)",l)
        if m: k.add(m.groups())
    return k
def ctx(f):
    c=collections.Counter(); hdr={}; fld={}
    for raw in open(f,errors='replace'):
        if raw.startswith('\\_weaklyReferenced'): break
        l=raw.rstrip('\n'); s=l.lstrip(' '); i=len(l)-len(s)
        s=re.sub(r'file:[^,]*, ','',s)
        ch=tuple((hdr.get(i-2*k,''),fld.get(i-2*k,'')) for k in (1,2,3))
        if s.startswith('\\_'):
            hdr[i]=(fld.get(i,''),s)
            for j in list(hdr):
                if j>i: del hdr[j]
        elif s.startswith('|'):
            fld[i]=s
        c[(ch,s)]+=1
    return c
def ta(g,p,n):
    t=a=0; bad=[]
    for x in set(p)|set(n):
        if p[x]==n[x]: continue
        if abs(n[x]-g[x])<abs(p[x]-g[x]): t+=1
        else: a+=1; bad.append((x,g[x],p[x],n[x]))
    return t,a,bad
od=sys.argv[1]; cells=sys.argv[2:] or sorted(os.listdir(od))
for c in cells:
    w=os.path.join(od,c)
    if not os.path.exists(w+'/g.uhdm') or not os.path.exists(w+'/n.uhdm'):
        print(f"{c:34s} NOGOLDEN/NORUN"); continue
    gk,pk,nk=idk(w+'/g.uhdm'),idk(w+'/p.uhdm'),idk(w+'/n.uhdm')
    newk=nk-gk-pk
    g,p,n=ctx(w+'/g.dump'),ctx(w+'/p.dump'),ctx(w+'/n.dump')
    t,a,bad=ta(g,p,n)
    d0=sum(((g-p)+(p-g)).values()); d1=sum(((g-n)+(n-g)).values())
    st='SAME' if p==n else 'MOVED'
    flag='AWAY' if (newk or a) else ''
    print(f"{c:34s} {st:5s} t={t} a={a} reach-diff {d0}->{d1} newkey={len(newk)} {flag}")
    for x in list(newk)[:4]: print('    NEWKEY',x)
    for x in bad[:int(os.environ.get('NB','4'))]:
        (ch,s),gg,pp,nn=x; print('    AWAY g=%d p=%d n=%d: %s  <in> %s'%(gg,pp,nn,s[:70],ch[0][0][1][:60] if ch[0][0] else ''))
