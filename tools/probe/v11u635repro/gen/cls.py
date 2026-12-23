import re,sys
def rd(f):
    d={}
    for l in open(f):
        m=re.match(r'(\S+) P=\[([^\]]*)\] N=\[([^\]]*)\] pn=(\S+)',l)
        if m: d[m[1]]=(m[2].split()[0],m[3].split()[0],m[4])
    return d
a=rd(sys.argv[1]); b=rd(sys.argv[2])
for k in sorted(a):
    pd,nd,sd=a[k]; pe,ne,se=b[k]
    neq = nd=='STRICT_EQUAL' and ne=='STRICT_EQUAL'
    peq = pd=='STRICT_EQUAL' and pe=='STRICT_EQUAL'
    fires = sd=='DIFF' or se=='DIFF'
    cls = ('EQ' if neq else 'NE') + ('_conv' if neq and not peq else '') + ('_fires' if fires else '')
    print(k, cls, pd, nd, sd, pe, ne, se)
