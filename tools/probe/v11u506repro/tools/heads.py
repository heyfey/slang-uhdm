import csv, filecmp, sys, os, re, subprocess
sys.path.insert(0,'/tmp/wt_v11u506/scripts')
import check_probe as cp, verify_golden as vg
A,B=sys.argv[1],sys.argv[2]
a={r['case']:r for r in csv.DictReader(open(f'p_{A}.csv'))}; b={r['case']:r for r in csv.DictReader(open(f'p_{B}.csv'))}
def head(g,db):
    o=subprocess.run([os.environ['UHDM_CMP'],g,db],stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True).stdout
    m=re.search(r'LHS:\s*(?:<null>|decompile:\s*\n(\S+: .*?), id:(\d+), line:(\d+):(\d+))',o)
    if not m: return ('?',0,0,0)
    if m.group(1) is None: return ('<null>',0,0,0)
    return (m.group(1),int(m.group(2)),int(m.group(3)),int(m.group(4)))
for k in sorted(a):
    if a[k]['status']!='NOT_EQUAL' or b[k]['status']!='NOT_EQUAL': continue
    f=k.replace('/','__')+'.uhdm'
    if filecmp.cmp(f'db_{A}/'+f,f'db_{B}/'+f,shallow=False): continue
    hit=vg.cache_load(cp.cache_dir(k)); g=hit[1]
    ha=head(g,f'db_{A}/'+f); hb=head(g,f'db_{B}/'+f)
    tag='SAME' if ha==hb else ('LATER' if (ha[2],ha[3],ha[1])<(hb[2],hb[3],hb[1]) else 'EARLIER?')
    print(tag,k,'|',ha,'|',hb)
