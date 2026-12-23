#!/usr/bin/env python3
# ref3.py <golden.dump> <pristine.dump> <patched.dump>: every ref_obj / ref_var whose
# vpiActual the patched binary writes differently from the pristine one, judged
# against golden at the same key (header + vpiParent, file paths dropped).
# Prints "chg= good= BREAK= nokey= resid="; BREAK / NOKEY details to stderr.
import re, sys
from collections import defaultdict
def refs(path):
    lines=[]
    for l in open(path, errors='replace'):
        if l.startswith('\\_weaklyReferenced'): break
        lines.append(l.rstrip('\n'))
    out=defaultdict(list)
    hdr=re.compile(r'^(\s*)\\_(ref_obj|ref_var): (.*)$')
    for i,l in enumerate(lines):
        m=hdr.match(l)
        if not m: continue
        ind=len(m.group(1))
        key=m.group(2)+': '+re.sub(r'file:[^,]*, ','',m.group(3))
        par,act='?','-'
        j=i+1
        while j<len(lines):
            s=lines[j]; lead=len(s)-len(s.lstrip(' '))
            if lead<=ind: break
            if lead==ind+2 and s.strip()=='|vpiParent:' and j+1<len(lines):
                par=re.sub(r'file:[^,]*, ','',lines[j+1].strip())
            if lead==ind+2 and s.strip()=='|vpiActual:' and j+1<len(lines):
                act=re.sub(r'file:[^,]*, ','',lines[j+1].strip())
            j+=1
        out[(key,par)].append(act)
    return out
g,p,q=(refs(a) for a in sys.argv[1:4])
chg=good=brk=nokey=0
for k in sorted(set(p)|set(q)):
    a,b=sorted(p.get(k,[])),sorted(q.get(k,[]))
    if a==b: continue
    chg+=1
    if k not in g:
        nokey+=1; print('NOKEY',k,'pris',a,'pat',b,file=sys.stderr); continue
    if sorted(g[k])==b: good+=1
    else:
        brk+=1; print('BREAK',k,'golden',sorted(g[k]),'pris',a,'pat',b,file=sys.stderr)
# also: refs where patched differs from golden (residual), count
res=sum(1 for k in g if k in q and sorted(g[k])!=sorted(q[k]))
print(f'chg={chg} good={good} BREAK={brk} nokey={nokey} resid={res}')
