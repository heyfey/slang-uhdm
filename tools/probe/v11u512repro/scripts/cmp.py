# cmp.py <control.csv> <new.csv>: rows whose status or strict column differ (csv-aware)
import csv,sys,collections
def rd(p):
    r=list(csv.DictReader(open(p)))
    k=[c for c in r[0] if c in('name','case')][0]
    return {(x[k],x.get('mode','')):(x['status'],x.get('strict','')) for x in r}
a,b=rd(sys.argv[1]),rd(sys.argv[2])
print('rows',len(a),len(b),'only-ctl',len(set(a)-set(b)),'only-new',len(set(b)-set(a)))
c=collections.Counter()
for k in sorted(set(a)&set(b)):
    if a[k]!=b[k]:
        c[a[k][0]+'->'+b[k][0]]+=1
        print(' ',k[0],k[1],a[k],'->',b[k])
print(dict(c))
