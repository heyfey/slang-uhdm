import os, re, sys, glob
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fence
ROOT='/tmp/wt_v11u506/tests/probe'
rx = re.compile(r"[A-Za-z_][A-Za-z0-9_.]*'\(")
cast=set(); allc=[]
for dp, ds, fs in os.walk(ROOT):
    ds[:] = [d for d in ds if not fence.fenced(d)]
    if 'dut.sv' in fs:
        rel = os.path.relpath(dp, ROOT)
        if fence.fenced(rel): continue
        allc.append(rel)
        # read every source file of the case
        for f in fs:
            if f.endswith(('.sv','.v','.svh','.vh')) and not fence.fenced(f):
                if rx.search(open(os.path.join(dp,f), errors='replace').read()):
                    cast.add(rel); break
lists=set()
for l in ('cl_probe.txt','boundary.txt','castnames.txt'):
    p='/tmp/wt_v11u506/tools/probe/r11u506repro/'+l
    if os.path.exists(p):
        lists |= {x.strip() for x in open(p) if x.strip() and not fence.fenced(x)}
allset=set(allc)
S = (cast | (lists & allset))
missing = lists - allset
print('all', len(allc), 'cast', len(cast), 'lists', len(lists), 'lists_missing', len(missing), 'S', len(S), file=sys.stderr)
open(sys.argv[1],'w').write('\n'.join(sorted(S))+'\n')
