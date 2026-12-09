import sys,re,collections
# multiset of (constant location, size, value) per dump
def rd(f):
    c=collections.Counter(); cur=None; sz=None
    for l in open(f):
        m=re.match(r'\s*\\_constant: , (line:\d+:\d+)',l)
        if m: cur=m.group(1); sz=None; continue
        if cur:
            m2=re.match(r'\s*\|vpiSize:(\d+)',l)
            if m2: sz=m2.group(1); continue
            m3=re.match(r'\s*\|(UINT|INT|BIN|HEX|DEC):(\S+)',l)
            if m3: c[(cur,sz,m3.group(2))]+=1; cur=None
    return c
g,p,n=(rd(x) for x in sys.argv[1:4])
for k in sorted(set(g)|set(p)|set(n), key=str):
    if not (g[k]==p[k]==n[k]): print(k, 'g',g[k],'p',p[k],'n',n[k])
