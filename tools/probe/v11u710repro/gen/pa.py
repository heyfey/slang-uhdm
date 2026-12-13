#!/usr/bin/env python3
# pa.py <dump>: per param_assign and cont_assign under uhdmtopModules (any depth): the Rhs
# object (kind, span, value, size, parent) -- one line each.
import sys,re
L=open(sys.argv[1]).read().split('\n')
try: t=next(i for i,l in enumerate(L) if l.startswith('|uhdmtopModules'))
except StopIteration: t=0
L=L[t:]
def ind(l): return len(l)-len(l.lstrip(' '))
def block(i):
    d=ind(L[i]); j=i+1; b=[]
    while j<len(L) and L[j].strip() and ind(L[j])>d: b.append(L[j]); j+=1
    return d,b
def kids(d,b):
    return [x.strip() for x in b if ind(x)==d+2]
def desc(i):
    h=L[i].strip(); d,b=block(i); k=kids(d,b)
    val=[x for x in k if re.match(r'\|(BIN|UINT|INT|HEX|DEC|STRING|OCT|SCAL):',x)]
    sz=[x[9:] for x in k if x.startswith('|vpiSize:')]
    par=''
    for n,x in enumerate(b):
        if x.strip()=='|vpiParent:' and ind(x)==d+2: par=b[n+1].strip().split(',')[0]; break
    ts='TS' if '|vpiTypespec:' in k else ''
    h=re.sub(r', endln:[0-9:]*','',h); h=re.sub(r', file:\S*','',h)
    return f"{h} {''.join(val)} sz={''.join(sz)} {ts} par={par}"
for i,l in enumerate(L):
    s=l.strip()
    if s.startswith('\\_param_assign:') or s.startswith('\\_cont_assign:'):
        d,b=block(i)
        if not b: continue
        rhs=lhs=None
        for n,x in enumerate(b):
            if ind(x)==d+2 and x.strip()=='|vpiRhs:': rhs=i+1+n+1
            if ind(x)==d+2 and x.strip()=='|vpiLhs:': lhs=i+1+n+1
        if rhs is None: continue
        ln=L[lhs].strip() if lhs else ''
        ln=re.sub(r', line.*','',ln)
        print(f"{s.split(',')[0][2:]} {re.sub(', endln.*','',s.split(', ',1)[1])} LHS {ln} RHS {desc(rhs)}")
