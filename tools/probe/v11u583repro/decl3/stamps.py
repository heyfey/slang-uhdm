#!/usr/bin/env python3
"""stamps.py <out dir of run.sh>: per cell, the constants that carry a
ref_typespec in the landing dump (n) and not in the base dump (p), keyed by
(parent header, constant span, value, reference name, actual typespec header),
each judged against golden's dump (g)."""
import os,re,sys,collections
idre=re.compile(r', id:\d+'); fre=re.compile(r'file:\S+, ')
def ents(f):
    L=[fre.sub('',idre.sub('',l.rstrip('\n'))) for l in open(f,errors='replace')]
    ind=lambda s: len(s)-len(s.lstrip())
    out=collections.Counter()
    for i,l in enumerate(L):
        if not l.lstrip().startswith('\\_constant:'): continue
        d=ind(l); par=''; val=''; ref=None
        j=i+1
        while j<len(L) and (not L[j].strip() or ind(L[j])>d):
            s=L[j].strip()
            if ind(L[j])==d+2:
                if s=='|vpiParent:' and j+1<len(L): par=L[j+1].strip()
                if s.split(':')[0] in('|UINT','|INT','|HEX','|BIN','|DEC','|REAL','|STRING','|SCAL'): val=s
                if s=='|vpiTypespec:' and j+1<len(L):
                    rn=L[j+1].strip(); act='<none>'
                    k=j+2
                    while k<len(L) and ind(L[k])>d+2:
                        if L[k].strip()=='|vpiActual:' and k+1<len(L): act=L[k+1].strip(); break
                        k+=1
                    ref=(rn,act)
            j+=1
        out[(par[:90],l.strip(),val,ref)]+=1
    return out
H=sys.argv[1]; tot=collections.Counter()
for c in sorted(os.listdir(H)):
    d=os.path.join(H,c)
    try: g,p,n=ents(d+'/g.dump'),ents(d+'/p.dump'),ents(d+'/n.dump')
    except FileNotFoundError: print(c,'missing dump'); continue
    add=n-p
    stamped=[k for k in add.elements() if k[3] is not None]
    good=0; bad=[]
    gg=collections.Counter(g)
    for k in stamped:
        if gg[k]>0: gg[k]-=1; good+=1
        else: bad.append(k)
    # golden constants with a reference at a place where ours has none
    miss=sum(v for k,v in (g-n).items() if k[3] is not None)
    print(f'{c:44s} stamped={len(stamped):3d} as-golden={good:3d} not-in-golden={len(bad):2d} golden-typed-ours-not={miss}')
    tot['stamped']+=len(stamped); tot['good']+=good; tot['bad']+=len(bad)
    # a stamp golden lacks at the same place and parent: is it golden's
    # reference (name, actual) on golden's constant at the same span, the
    # parent or the value written differently by the base binary too (the
    # head's object, not this law's)?
    pp=collections.Counter(p)
    for k in bad:
        # golden's constants not already matched by an exact stamp
        rel=[q for q in gg if gg[q]>0 and q[1]==k[1] and q[3]==k[3]]
        if rel: gg[rel[0]]-=1
        base=[q for q in pp if q[1]==k[1] and q[0]==k[0] and q[2]==k[2] and q[3] is None]
        cls='HEAD-OBJECT' if rel and base else 'LAW-BREAK'
        tot[cls]+=1
        print('    ',cls,k[1][:40],'|',k[2],'|',k[3][0][:30],'| ours parent',k[0][:45],'| golden parent',(rel[0][0][:45]+' '+rel[0][2]) if rel else '-')
    for k in bad[:0]:
        print('     OURS  ',k[1][:40],'|',k[2],'|',k[3][0][:50],'->',k[3][1][:60],'| parent',k[0][:50])
        for q in g:
            if q[1]==k[1] and q[0]==k[0]: print('     GOLDEN',q[1][:40],'|',q[2],'|',(q[3][0][:50]+' -> '+q[3][1][:60]) if q[3] else 'no typespec')
print(dict(tot))
