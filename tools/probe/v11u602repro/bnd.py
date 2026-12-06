# bnd.py <golden.dump> <pristine.dump> <patched.dump>: every vpiLeftRange /
# vpiRightRange object (its subtree, parents and files left out) of the three
# dumps; prints what the patch ADDED or REMOVED against pristine and whether
# golden has it, then what still differs from golden.
import sys,re
def scan(fn):
    L=open(fn).read().split('\n'); out=[]
    for i,l in enumerate(L):
        m=re.match(r'^( *)\|vpi(Left|Right)Range:',l)
        if not m: continue
        ind=len(m.group(1)); sub=[]; skipnext=False
        for j in range(i+1,len(L)):
            s=L[j]; si=len(s)-len(s.lstrip())
            if j>i+1 and si<=ind: break
            t=s.strip()
            if skipnext: skipnext=False; continue
            if t.startswith('|vpiParent'): skipnext=True; continue
            if t.startswith('|vpiFile') : continue
            t=re.sub(r'file:[^,]*,? ?','',t); t=re.sub(r'\(\d+\)','',t)
            sub.append(t)
        # context: walk up for the nearest enclosing objects
        ctx=[];cur=ind
        for j in range(i-1,-1,-1):
            s=L[j]; si=len(s)-len(s.lstrip())
            if si<cur and s.strip().startswith('\\_'):
                ctx.append(re.sub(r',? ?(file|line|endln):[^,]*','',s.strip()[2:])[:40]); cur=si
                if len(ctx)>=3: break
        out.append((m.group(2)[0], ' / '.join(reversed(ctx)), ' ; '.join(sub)))
    return out
def short(b):
    s=b[2]
    k=s.split(':')[0][2:] if s.startswith('\\_') else s[:10]
    op=re.search(r'vpiOpType:(\d+)',s); v=re.search(r'\|((?:U?INT|BIN|HEX|DEC):[^ ;]*)',s); sp=re.search(r'line:(\d+:\d+)',s)
    dec=re.search(r'vpiDecompile:([^;]*)',s)
    return f"{b[0]}:{k}{'@'+sp.group(1) if sp else ''}{'[op'+op.group(1)+']' if op else ''}{'['+v.group(1)+']' if v else ''}{'{'+dec.group(1).strip()+'}' if dec else ''}"
g,p,n=[scan(f) for f in sys.argv[1:4]]
from collections import Counter
cg,cp,cn=Counter(x[2] for x in g),Counter(x[2] for x in p),Counter(x[2] for x in n)
added=cn-cp; removed=cp-cn
print(f"bounds g={len(g)} p={len(p)} n={len(n)}  g==p:{cg==cp} g==n:{cg==cn}")
# added by patch: is each in golden (beyond what pristine had)?
for k,c in added.items():
    ing=max(0,cg[k]-cp[k])
    print(f"  ADDED x{c} {'IN-GOLDEN' if ing>=c else ('PARTIAL' if ing>0 else 'NOT-IN-GOLDEN')}: {short(('?','',k))}")
for k,c in removed.items():
    exc=max(0,cp[k]-cg[k])
    print(f"  REMOVED x{c} {'WAS-EXTRA(ok)' if exc>=c else 'GOLDEN-HAS-IT(BREAK)'}: {short(('?','',k))}")
miss=cg-cn
for k,c in miss.items(): print(f"  GOLDEN-ONLY(after patch) x{c}: {short(('?','',k))}")
extra=cn-cg
for k,c in extra.items(): print(f"  OURS-ONLY(after patch) x{c}: {short(('?','',k))}")
