#!/usr/bin/env python3
"""census507.py: first-divergence census of the sv-tests stage of the control sweep
(default /tmp/int505).  For every DIFFERENT row: uhdm-cmp golden vs ours, head reduced to
(LHS object kind, RHS object kind, first |vpi... line of one block absent from the other,
which side has it).  For every STRICT_NOTEQUAL row: the strict comparator's first field
(the csv's strict column) plus the first lhsPath/rhsPath kinds when STRICT_CMP is set.
LHS is golden (Surelog v1.88).  Usage: census507.py OUTDIR [CTL]   (UHDM_CMP set)."""
import os, sys, re, csv, subprocess, collections, json
from concurrent.futures import ThreadPoolExecutor
OUT = sys.argv[1]; CTL = sys.argv[2] if len(sys.argv) > 2 else '/tmp/int505'
CMP = os.environ['UHDM_CMP']; assert os.access(CMP, os.X_OK)
SCMP = os.environ.get('STRICT_CMP')
fl = [l for l in open('tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=', 1)[1]))
def fenced(name): return any(re.search(r'\b' + re.escape(f) + r'\b', name) for f in FENCED)
def kindof(block):
    return next((l.split(':')[0].strip() for l in block if re.match(r'\s*\w+: ', l)), '?')
def head(g, o):
    out = subprocess.run([CMP, g, o], capture_output=True, text=True, timeout=1200)
    txt = out.stdout + out.stderr
    if out.returncode == 0: return ('EQUAL', '', '', '')
    m = re.search(r'LHS:\n(.*?)\nRHS:[ \t]*(.*)', txt, re.S)
    if not m: return ('?', '?', txt[:60].replace('\n', ' '), '')
    L, R = m.group(1).split('\n'), m.group(2).split('\n')
    kl = kindof(L)
    if R and R[0].startswith('<null>'):
        # a singular slot golden fills and ours leaves empty: name the slot's
        # owner (the LHS object's parent kind) as the field.
        par = next((L[i + 1].strip()[2:].split(':')[0] for i, l in enumerate(L[:-1])
                    if l.strip() == '|vpiParent:'), '?')
        return (kl, '<null>', 'under ' + par, 'golden-only')
    kr = kindof(R)
    norm = lambda s: re.sub(r', id:\d+', '', s)
    Ls, Rs = [norm(x) for x in L[:4000]], [norm(x) for x in R[:4000]]
    sL, sR = set(Ls), set(Rs)
    only_l = [x for x in Ls if x not in sR and x.strip().startswith('|')]
    only_r = [x for x in Rs if x not in sL and x.strip().startswith('|')]
    if only_l: return (kl, kr, only_l[0].strip().split(':')[0], 'golden-only')
    if only_r: return (kl, kr, only_r[0].strip().split(':')[0], 'ours-only')
    return (kl, kr, 'struct/order', '')
def strict_head(g, o, field):
    if not SCMP: return ('-', '-', field, 'strict')
    out = subprocess.run([SCMP, g, o], capture_output=True, text=True, timeout=1200)
    t = out.stdout + out.stderr
    a = re.search(r'A: \S*\t(\w+)', t); b = re.search(r'B: \S*\t(\w+)', t)
    return (a.group(1) if a else '-', b.group(1) if b else '-', field, 'strict')
def gold_from_cmds(d):
    m = re.search(r'golden cache hit (\S+)\)', open(d + '/cmds.txt').read())
    return m.group(1) + '/golden.uhdm' if m else None
def family(case):
    p = case.split('/')
    if p[0] == 'generated': return 'generated/' + p[1]
    return p[0]
jobs = []
for r in csv.DictReader(open(f'{CTL}/svtests.csv')):
    if r['status'] not in ('DIFFERENT', 'STRICT_NOTEQUAL') or fenced(r['case']): continue
    d = f"{CTL}/svtests/work/{r['case'][:-3] if r['case'].endswith('.sv') else r['case']}"
    if not os.path.isdir(d): continue
    g = gold_from_cmds(d); o = d + '/slang.uhdm'
    if g and os.path.exists(g) and os.path.exists(o): jobs.append((r['status'], r['case'], g, o, r['strict']))
print('jobs', len(jobs), flush=True)
def run(j):
    try:
        return head(j[2], j[3]) if j[0] == 'DIFFERENT' else strict_head(j[2], j[3], re.sub(r'\(.*', '', j[4].replace('differ:', '')))
    except Exception as e:
        return ('ERR', '', str(e)[:40], '')
with ThreadPoolExecutor(int(os.environ.get('JOBS', '2'))) as ex: res = list(ex.map(run, jobs))
rows = [(j[0], j[1], family(j[1])) + h for j, h in zip(jobs, res)]
json.dump(rows, open(OUT + '/census_rows.json', 'w'))
print('censused', collections.Counter(r[0] for r in rows))
