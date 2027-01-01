import sys,re,os
# the cont_assign Rhs of each cont_assign in the top section: kind value size
def parse(p):
    L=open(p,errors='replace').read().split('\n'); sec=None; out=[]
    for i,l in enumerate(L):
        if l.startswith('|uhdmallModules:'): sec='def'
        elif l.startswith('|uhdmtopModules:'): sec='top'
        m=re.match(r'^(\s*)\\_cont_assign: , line:(\d+:\d+)',l)
        if not(m and sec=='top'): continue
        ind=len(m.group(1)); j=i+1; rec={'at':m.group(2)}
        while j<len(L):
            s=len(L[j])-len(L[j].lstrip())
            if s<=ind: break
            if s==ind+2 and L[j].strip()=='|vpiRhs:':
                k=j+1; rec['k']=re.sub(r': .*','',L[k].strip().lstrip('\\_')); kin=len(L[k])-len(L[k].lstrip()); k+=1
                while k<len(L):
                    sk=len(L[k])-len(L[k].lstrip())
                    if sk<=kin: break
                    t=L[k].strip()
                    if sk==kin+2:
                        for f in ('|vpiDecompile:','|vpiSize:','|UINT:','|INT:','|REAL:','|HEX:','|vpiOpType:'):
                            if t.startswith(f): rec[f.strip('|:')]=t[len(f):]
                    k+=1
            j+=1
        if 'k' in rec: out.append(rec)
    return out
d=sys.argv[1]
g,p,n=(parse(os.path.join(d,x+'.dump')) for x in 'gpn')
f=lambda r:' '.join(f'{k}={v}' for k,v in r.items() if k!='at')
for i in range(max(len(g),len(p),len(n))):
    a=g[i] if i<len(g) else {}; b=p[i] if i<len(p) else {}; c=n[i] if i<len(n) else {}
    m='=' if a==b==c else ('N' if a==c else ('B' if a==b else ('x' if b==c else '~')))
    print(m, a.get('at'), 'G[',f(a),']', '' if m=='=' else f'P[ {f(b)} ] N[ {f(c)} ]')
