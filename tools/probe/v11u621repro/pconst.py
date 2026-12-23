#!/usr/bin/env python3
# pconst.py <dump>: the constant Rhs of every param_assign of the dump, one line each:
# <param line:col> <decompile> <size> <value> <consttype>
import sys,re
L=open(sys.argv[1]).read().splitlines()
out=[]
for i,l in enumerate(L):
    m=re.match(r'^(\s*)\\_param_assign: , line:(\S+)',l)
    if not m: continue
    ind=len(m.group(1))
    # find vpiRhs at ind+2
    j=i+1
    while j<len(L) and not (L[j].startswith(' '*(ind+2)+'|vpiRhs:')):
        if re.match(r'^\s{0,%d}\S'%ind,L[j]): break
        j+=1
    if j>=len(L) or not L[j].strip().startswith('|vpiRhs'): continue
    r=L[j+1].strip()
    if not r.startswith('\\_constant'): out.append(f"{m.group(2)} {r.split(',')[0]}"); continue
    rind=len(L[j+1])-len(L[j+1].lstrip())
    f={}
    k=j+2
    while k<len(L) and (len(L[k])-len(L[k].lstrip()))>rind:
        s=L[k].strip()
        if (len(L[k])-len(L[k].lstrip()))==rind+2:
            for key in ('vpiDecompile:','vpiSize:','vpiConstType:'):
                if s.startswith('|'+key): f[key]=s[len(key)+1:]
            mm=re.match(r'\|(INT|UINT|BIN|HEX|DEC|OCT|STRING|REAL):(.*)',s)
            if mm: f['v']=mm.group(1)+':'+mm.group(2)
            if s.startswith('|vpiTypespec'): f['ts']='ts'
        k+=1
    out.append(f"{m.group(2)} d={f.get('vpiDecompile:')} s={f.get('vpiSize:')} {f.get('v')} ct={f.get('vpiConstType:')} {f.get('ts','-')}")
print('\n'.join(out))
