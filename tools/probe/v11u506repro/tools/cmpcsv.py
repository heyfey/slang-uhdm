import csv, sys, collections
a={r['case']:r for r in csv.DictReader(open(sys.argv[1]))}; b={r['case']:r for r in csv.DictReader(open(sys.argv[2]))}
rank={'EQUAL':2,'STRICT_NOTEQUAL':1}
sub=None
if len(sys.argv)>3: sub=set(l.strip() for l in open(sys.argv[3]) if l.strip())
mv=collections.Counter(); away=[]; tow=[]
for k in a:
    if sub is not None and k not in sub: continue
    x=a[k]['status']; y=b.get(k,{}).get('status')
    if x!=y:
        mv[(x,y)]+=1
        (away if rank.get(y,0)<rank.get(x,0) else tow).append((k,x,y))
    else: mv[(x,'same')]+=1
for k,v in sorted(mv.items()): print(k,v)
print('toward',len(tow),'away',len(away))
for t in away: print('AWAY',*t)
