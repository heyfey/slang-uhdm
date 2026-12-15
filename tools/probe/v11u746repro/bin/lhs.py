#!/usr/bin/env python3
# lhs.py DUMP: for each param_assign under an interface_inst that is not a top-level
# instance (a port view), print view, Lhs name, and the Lhs object: FULL(parent) when
# the dump prints it here for the first time, else SEEN (an object printed before:
# for a definition-named Lhs that is the definition's own parameter).
import sys,re
L=open(sys.argv[1]).read().split('\n')
for i,l in enumerate(L):
    m=re.match(r'^(\s*)\\_param_assign:',l)
    if not m: continue
    ind=len(m.group(1))
    par=re.search(r'\\_(\w+): \S+ \((work@[^)]*)\)',L[i+2]) if i+2<len(L) else None
    if not par or par.group(1)!='interface_inst': continue
    view=par.group(2)
    if re.fullmatch(r'work@top\.[a-z0-9]+(\[\d+\])?',view) or view.count('.')==0: continue
    j=i+1
    while j<len(L) and (len(L[j])-len(L[j].lstrip())>ind):
        if L[j].strip()=='|vpiLhs:':
            lhs=L[j+1].strip(); full=''
            if j+2<len(L) and L[j+2].strip()=='|vpiParent:':
                pm=re.search(r'\\_(\w+): ?\S* ?\(?([^),]*)',L[j+3]); full='FULL(^'+L[j+3].strip()[:60]+')'
            else: full='SEEN'
            print(f"{view} lhs={lhs.split(',')[0]} {full}")
            break
        j+=1
