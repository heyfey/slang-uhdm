#!/usr/bin/env python3
# scanrep.py <f0/len.txt> [<f1/len.txt>]: rows with >1 md5 per stage; with two scans: byte movers at each length
import sys, collections
def rd(p):
    d={}
    for l in open(p):
        x=l.split()
        if len(x)>=3: d[x[1]]=x[2:]
    return d
a=rd(sys.argv[1])
def st(k): return k.split('/')[0]
def var(d):
    c=collections.Counter(); rows=[]
    for k,v in d.items():
        if len(set(v))>1: c[st(k)]+=1; rows.append(k)
    return c,rows
c,r=var(a); print('scan1 rows',len(a),'multi-md5',sum(c.values()),dict(c))
if len(sys.argv)>2:
    b=rd(sys.argv[2]); c2,r2=var(b); print('scan2 rows',len(b),'multi-md5',sum(c2.values()),dict(c2))
    for k in r2: print('  VARIES2',k)
    mv=collections.Counter(); ml=[]
    for k in a:
        if k in b and a[k][2]!=b[k][2]: mv[st(k)]+=1; ml.append(k)   # length index 2 = 120
    print('byte movers at L120', sum(mv.values()), dict(mv))
    open(sys.argv[2]+'.movers120','w').write('\n'.join(ml)+'\n')
    miss=[k for k in a if k not in b]; print('missing in scan2',len(miss))
    nonew=[k for k in a if k in b and (('NONE' in a[k])!=('NONE' in b[k]))]; print('db presence differs',len(nonew),nonew[:5])
else:
    open(sys.argv[1]+'.vary','w').write('\n'.join(r)+'\n')
