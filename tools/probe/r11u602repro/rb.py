import sys,re
# print each vpiLeftRange/vpiRightRange object: kind, span, value/op, in order, per dump
def scan(fn):
    L=open(fn).read().split('\n'); out=[]
    for i,l in enumerate(L):
        m=re.match(r'^( *)\|vpi(Left|Right)Range:',l)
        if not m: continue
        ind=len(m.group(1)); obj=L[i+1].strip()
        k=re.match(r'\\_(\w+): .*?(line:[\d:]+)?',obj)
        kind=obj.split(':')[0][2:]; span=re.search(r'line:(\d+:\d+)',obj); span=span.group(1) if span else '-'
        info=''
        for j in range(i+2,min(i+40,len(L))):
            s=L[j]; si=len(s)-len(s.lstrip())
            if si<=ind+2 and s.strip().startswith('|'): 
                if si<=ind: break
            t=s.strip()
            if si==ind+2 and (t.startswith('|vpiOpType') or t.startswith('|INT') or t.startswith('|UINT') or t.startswith('|BIN') or t.startswith('|HEX')):
                info+=t[1:]+' '
        out.append(f"{m.group(2)[0]}:{kind}@{span}[{info.strip()}]")
    return out
a=scan(sys.argv[1]); b=scan(sys.argv[2])
print('G:',' '.join(a)); print('S:',' '.join(b)) if a!=b else print('S: same')
