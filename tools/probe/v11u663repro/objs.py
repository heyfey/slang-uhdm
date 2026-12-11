#!/usr/bin/env python3
# objs.py <golden> <base> <patched> [-v]: per-key object accounting.
# prints: tot=g/b/n unr=g/b/n newunr=<k> idnew=<k> rbeyond=b/n  (rbeyond: reached objects above golden's, per key summed)
import sys, subprocess, collections
import os
IDLIST=os.environ['IDLIST']    # object lister: '<n> <kind> '<name>' <line:col> ^<parent kind> ...'
UNREACH=os.environ['UNREACH']  # lister of the objects a listener walk from the designs does not reach
def lst(tool,f):
    c=collections.Counter()
    r=subprocess.run([tool,f],capture_output=True,text=True)
    for l in r.stdout.splitlines():
        if tool==IDLIST:
            p=l.split(' ',1)
            if len(p)==2: c[p[1]]+=1
        else: c[l]+=1
    return c
g,b,n=sys.argv[1:4]; v='-v' in sys.argv
A={x:lst(IDLIST,x) for x in (g,b,n)}
U={x:lst(UNREACH,x) for x in (g,b,n)}
R={x:A[x]-U[x] for x in (g,b,n)}
newunr=U[n]-U[b]
idnew={k:c-max(A[g][k],A[b][k]) for k,c in A[n].items() if c>max(A[g][k],A[b][k])}
rb={x:sum((R[x]-R[g]).values()) for x in (b,n)}
rup={k:c-max(R[g][k],R[b][k]) for k,c in R[n].items() if c>max(R[g][k],R[b][k])}
print(f"tot={sum(A[g].values())}/{sum(A[b].values())}/{sum(A[n].values())} unr={sum(U[g].values())}/{sum(U[b].values())}/{sum(U[n].values())} newunr={sum(newunr.values())} idnew={sum(idnew.values())} rbeyond={rb[b]}/{rb[n]} rup={sum(rup.values())}")
if v:
    for k,c in sorted(newunr.items()): print("  NEWUNR",c,k)
    for k,c in sorted(idnew.items()): print("  IDNEW",c,k, "(reached g/b/n %d/%d/%d)"%(R[g][k],R[b][k],R[n][k]))
    for k,c in sorted(rup.items()): print("  RUP",c,k)
