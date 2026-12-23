#!/usr/bin/env python3
"""stamps2.py <run.sh out dir>...: per cell, the typed constants (constant
header, value, name of its ref_typespec, the actual's header) counted in
golden, the base binary and the patched binary, WITHOUT the constant's
parent in the key. A key the patched binary holds more often than the base
AND more often than golden is a reference golden lacks."""
import os,re,sys,collections
idre=re.compile(r', id:\d+'); fre=re.compile(r'((?:file|vpiDefFile|vpiFile):)\S*/')
def typed(f):
    L=[fre.sub(r'\1',idre.sub('',l.rstrip('\n'))) for l in open(f,errors='replace')]
    c=collections.Counter()
    for i,l in enumerate(L):
        s=l.strip()
        if not s.startswith('\\_constant:'): continue
        d=len(l)-len(l.lstrip()); val=ref=act=None; j=i+1
        while j<len(L):
            m=L[j]; dm=len(m)-len(m.lstrip()); t=m.strip()
            if dm<=d: break
            if dm==d+2 and re.match(r'\|(UINT|INT|HEX|BIN|OCT|DEC|REAL|STRING|SCAL):',t): val=t
            if dm==d+2 and t=='|vpiTypespec:' and j+1<len(L):
                ref=L[j+1].strip()
                for k in range(j+2,min(j+10,len(L))):
                    if L[k].strip()=='|vpiActual:': act=L[k+1].strip(); break
            j+=1
        if ref: c[(s,val,ref,act)]+=1
    return c
tot=bad=0
for H in sys.argv[1:]:
    for cell in sorted(os.listdir(H)):
        d=os.path.join(H,cell)
        try: g,p,n=[typed(f'{d}/{x}.dump') for x in 'gpn']
        except FileNotFoundError: continue
        add={k:n[k]-p[k] for k in n if n[k]>p[k]}
        over={k:n[k]-g[k] for k in add if n[k]>g[k]}
        gap={k:g[k]-n[k] for k in g if g[k]>n[k]}
        tot+=sum(add.values()); bad+=sum(over.values())
        print(f'{cell:42s} typed added={sum(add.values()):3d} beyond golden={sum(over.values()):2d} golden typed, ours not={sum(gap.values()):2d}')
        for k,v in over.items(): print('     BEYOND x%d g=%d p=%d n=%d %s | %s | %s -> %s'%(v,g[k],p[k],n[k],k[0][:44],k[1],k[2],(k[3] or '')[:50]))
print('added',tot,'beyond golden',bad)
