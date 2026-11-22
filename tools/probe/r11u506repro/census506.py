#!/usr/bin/env python3
"""census501.py: first-divergence census over the control sweep /tmp/int498 (all four stages)."""
import os, sys, re, csv, glob, subprocess, collections, json
from concurrent.futures import ThreadPoolExecutor
CTL='/tmp/int504'; OUT=sys.argv[1]
sys.path.insert(0, 'scripts'); import check_probe as cp
CMP = os.environ['UHDM_CMP']; assert os.access(CMP, os.X_OK)
fl = [l for l in open('tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=',1)[1]))
def fenced(name): return any(re.search(r'\b'+re.escape(f)+r'\b', name) for f in FENCED)
def head(g, o):
    out = subprocess.run([CMP, g, o], capture_output=True, text=True, timeout=600)
    txt = out.stdout + out.stderr
    if out.returncode == 0: return ('EQUAL', '', '')
    m = re.search(r'LHS:\n(.*?)\nRHS:\n(.*)', txt, re.S)
    if not m: return ('?', txt[:60].replace('\n', ' '), '')
    L, R = m.group(1).split('\n'), m.group(2).split('\n')
    kind = next((l.split(':')[0].strip() for l in L if re.match(r'\w+: ', l)), '?')
    norm = lambda s: re.sub(r', id:\d+', '', s)
    Ls, Rs = [norm(x) for x in L[:4000]], [norm(x) for x in R[:4000]]
    sL, sR = set(Ls), set(Rs)
    only_l = [x for x in Ls if x not in sR and x.strip().startswith('|')]
    only_r = [x for x in Rs if x not in sL and x.strip().startswith('|')]
    if only_l and kind=="logic_typespec" and only_l[0].strip().startswith("|vpiRange"): open(os.environ["LOGD"]+"/"+re.sub(r"\W","_",g+o)[-150:]+".txt","w").write(g+"\n"+o+"\n"+txt[:200000])
    if only_l: return (kind, only_l[0].strip().split(':')[0], 'golden-only')
    if only_r: return (kind, only_r[0].strip().split(':')[0], 'ours-only')
    return (kind, 'struct/order', '')
def gold_from_cmds(d):
    m = re.search(r'golden cache hit (\S+)\)', open(d + '/cmds.txt').read())
    return m.group(1) + '/golden.uhdm' if m else None
jobs = []
allowed = {r['name'] for r in csv.DictReader(open('results/golden_surelog.csv'))}
allowed = {n for n in allowed if not fenced(n)}
for stage in ('surelog', 'uhdm2rtlil'):
    for r in csv.DictReader(open(f'{CTL}/{stage}.csv')):
        if r['status'] != 'CMP_NOTEQUAL': continue
        if stage == 'surelog' and r['name'] not in allowed: continue
        if fenced(r['name']): continue
        ds = [d for d in glob.glob(f"{CTL}/{stage}/{r['mode']}/{r['name']}-*") if os.path.basename(d).rsplit('-',1)[0] == r['name']]
        if not ds: continue
        g = gold_from_cmds(ds[0]); o = ds[0] + '/slang.uhdm'
        if g and os.path.exists(g) and os.path.exists(o): jobs.append((stage, f"{r['name']}/{r['mode']}", g, o))
for r in csv.DictReader(open(f'{CTL}/svtests.csv')):
    if r['status'] != 'DIFFERENT': continue
    d = f"{CTL}/svtests/work/{r['case'][:-3] if r['case'].endswith('.sv') else r['case']}"
    if not os.path.isdir(d): continue
    g = gold_from_cmds(d); o = d + '/slang.uhdm'
    if g and os.path.exists(g) and os.path.exists(o): jobs.append(('svtests', r['case'], g, o))
for r in csv.DictReader(open(f'{CTL}/probe.csv')):
    if r['status'] != 'NOT_EQUAL': continue
    rel = r['case']; g = os.path.join(cp.cache_dir(rel), 'golden.uhdm'); o = f'{CTL}/probe/{rel.replace("/", "__")}.uhdm'
    if os.path.exists(g) and os.path.exists(o): jobs.append(('probe', rel, g, o))
print('jobs', len(jobs), flush=True)
with ThreadPoolExecutor(1) as ex: res = list(ex.map(lambda j: head(j[2], j[3]), jobs))
rows = [(j[0], j[1]) + h for j, h in zip(jobs, res)]
json.dump(rows, open(OUT + '/census_rows.json', 'w'))
print('censused', collections.Counter(r[0] for r in rows))
