import sys,re,os
# ft2.py <cell dir> <map> <section> <container> <field>
CONT={'p01_param':('param_assign','vpiRhs'),'p02_localparam':('param_assign','vpiRhs'),'p03_ca':('cont_assign','vpiRhs'),
 'p04_netdecl':('cont_assign','vpiRhs'),'p05_varinit':('logic_var','vpiExpr'),'p06_range':('range','vpiLeftRange'),
 'p07_port':('module_inst','vpiHighConn'),'p08_gencond':('gen_if','vpiCondition'),'p09_delay':('cont_assign','vpiDelay'),
 'p10_proc':('assignment','vpiRhs'),'p11_caseitem':('case_item','vpiExpr')}
def load(p,sec):
    L=open(p,errors='replace').read().split('\n'); cur=None; out=[]
    for l in L:
        if l.startswith('|uhdmallModules:'): cur='def'
        elif l.startswith('|uhdmtopModules:'): cur='top'
        elif re.match(r'^\|uhdm',l): cur='x'
        elif re.match(r'^\\_',l) and cur=='top' and not l.startswith('\\_module_inst'): cur='tail'
        out.append((cur,l))
    return out
def desc(L,k):
    l=L[k][1]; ind=len(l)-len(l.lstrip()); m=re.match(r'^\s*\\_(\w+):',l); kind=m.group(1) if m else l.strip()
    f={}; j=k+1
    while j<len(L):
        t=L[j][1]; s=len(t)-len(t.lstrip())
        if s<=ind: break
        t=t.strip()
        if s==ind+2:
            for x in ('|vpiDecompile:','|vpiSize:','|UINT:','|INT:','|HEX:','|BIN:','|DEC:','|STRING:','|REAL:','|vpiOpType:'):
                if t.startswith(x): f[x.strip('|:')]=t[len(x):]
        j+=1
    loc='' if re.search(r'line:\d+',l) else ' noloc'
    if kind=='constant':
        v=[f'{a}:{b}' for a,b in f.items() if a in ('UINT','INT','HEX','BIN','DEC','STRING','REAL')]
        return f"const {v[0] if v else '?'} s={f.get('vpiSize','?')} d={f.get('vpiDecompile','?')}{loc}"
    return kind+(' op'+f['vpiOpType'] if 'vpiOpType' in f else '')+loc
def find(L,sec,ln,cont,field):
    for k,(c,l) in enumerate(L):
        if c!=sec: continue
        if re.match(r'^\s*\\_'+cont+r': .*line:'+str(ln)+r':',l):
            ind=len(l)-len(l.lstrip()); j=k+1
            while j<len(L):
                t=L[j][1]; s=len(t)-len(t.lstrip())
                if s<=ind: break
                if t.strip()=='|'+field+':':
                    return desc(L,j+1)
                j+=1
    return '-'
d,mp,sec,pos=sys.argv[1:5]
cont,field=CONT[pos]
G=load(os.path.join(d,'g.dump'),sec); N=load(os.path.join(d,'n.dump'),sec); P=load(os.path.join(d,'p.dump'),sec)
for l in open(mp):
    ln,col,ek,*e=l.split(); ln=int(ln)
    a,b,c=(find(X,sec,ln,cont,field) for X in (G,P,N))
    m='=' if a==c else ('B' if a==b else 'x')
    print(f"{m} {ek:14} G[{a}] O[{c}]"+('' if b==c else f" base[{b}]"))
