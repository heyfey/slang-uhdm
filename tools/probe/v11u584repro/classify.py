import os,re,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from grid import blocks, summ
R=sys.argv[1] if len(sys.argv)>1 else 'grid'
norm=lambda s: s.replace('short_real_typespec','real_typespec').replace('time_typespec','real_typespec')
stats={}; bad=[]; gap=[]
for c in sorted(os.listdir(R)):
    d=f'{R}/{c}'
    if not os.path.exists(d+'/b.dump') or not os.path.exists(d+'/g.dump'): continue
    gd,ad,bd=[open(f'{d}/{x}.dump',errors='replace').read() for x in 'gab']
    for p in open(d+'/params').read().split():
        g,a,b=blocks(gd,p),blocks(ad,p),blocks(bd,p)
        if not g: continue
        acted = a!=b
        gconst = 'vpiRhs:\n  \\_constant' in g
        ok = norm(g)==norm(b)
        key=('acted' if acted else 'noact', 'gconst' if gconst else 'gop', 'match' if ok else 'diff')
        stats[key]=stats.get(key,0)+1
        if acted and not ok: bad.append(f'{c} {p} g={summ(g)} b={summ(b)}')
        if gconst and not acted and not ok: gap.append(f'{c} {p} g={summ(g)} a={summ(a)}')
for k in sorted(stats): print(k,stats[k])
print('--- acted, differs from golden (excluding shortreal/realtime typespec kind):',len(bad))
print('\n'.join(bad))
open(R+'.gap','w').write('\n'.join(gap)+'\n')
