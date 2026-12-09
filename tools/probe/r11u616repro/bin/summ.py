import sys,re,os
# summarize var m in class rec: kind, typespec actual (kind,name,loc), parent of that typespec
def summ(dump):
    L=open(dump).read().split('\n')
    out=[]
    for i,l in enumerate(L):
        m=re.match(r'^(\s*)\\_(\w+): \((?:[\w:@]*::)?rec::m\)', l)
        if m and i>0 and ('vpiVariables' in L[i-1] or 'vpiReg' in L[i-1]):
            ind=len(m.group(1)); kind=m.group(2); act='-'
            for j in range(i+1,min(i+40,len(L))):
                if re.match(r'^\s{0,%d}\S'%ind,L[j]) : break
                if 'vpiActual' in L[j]:
                    act=L[j+1].strip().replace('\\_',''); break
                if 'vpiReg:' in L[j]:
                    act='reg:'+L[j+1].strip().replace('\\_',''); break
            out.append(kind+' -> '+act)
    # parent of the actual if unnamed: search weaklyReferenced
    return out
for d in sys.argv[1:]:
    g=summ(os.path.join(d,'surelog.dump')); o=summ(os.path.join(d,'slang.dump'))
    print(os.path.basename(d.rstrip('/')),'| G:',' ; '.join(g[:2]),'| O:',' ; '.join(o[:2]))
