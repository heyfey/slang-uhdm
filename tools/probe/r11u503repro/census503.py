#!/usr/bin/env python3
"""census503.py: re-census of the `constant / vpiDecompile golden-only` head over the control
sweep given as argv[1] (all four stages). For each row whose first uhdm-cmp divergence is a
golden constant whose vpiDecompile line is absent from ours, record the golden constant block,
our object at that slot (kind, decompile, size, op type), the parent kind, and the source text at
the span (probe cases only). Run from the checkout root with UHDM_CMP set; writes rows503.json
into argv[2]. Fenced names are excluded by word boundary and never printed."""
import os, sys, re, csv, glob, subprocess, collections, json
from concurrent.futures import ThreadPoolExecutor
CTL = sys.argv[1]; OUT = sys.argv[2]
sys.path.insert(0, 'scripts'); import check_probe as cp
CMP = os.environ['UHDM_CMP']; assert os.access(CMP, os.X_OK)
fl = [l for l in open('tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=', 1)[1]))
def fenced(name): return any(re.search(r'\b' + re.escape(f) + r'\b', name) for f in FENCED)
def block(lines):
    """first object block of a side: kind, fields, parent kind"""
    d = {'kind': '?', 'line': '', 'parent': '?'}
    i = 0
    while i < len(lines) and not re.match(r'\w+: ', lines[i]): i += 1
    if i >= len(lines): return d
    m = re.match(r'(\w+): (.*?), id:\d+(?:, line:(\S+), endln:(\S+))?', lines[i])
    if m: d['kind'], d['name'], d['line'], d['end'] = m.group(1), m.group(2), m.group(3) or '', m.group(4) or ''
    for j in range(i + 1, min(i + 40, len(lines))):
        l = lines[j]
        if l == '' or re.match(r'\w+: ', l): break
        if l.startswith('|vpiParent:') and j + 1 < len(lines):
            pm = re.match(r'\\_(\w+):', lines[j + 1]); d['parent'] = pm.group(1) if pm else '?'
        fm = re.match(r'\|(vpi\w+|BIN|UINT|INT|HEX|DEC|OCT|STRING|REAL):(.*)', l)
        if fm and fm.group(1) not in d: d[fm.group(1)] = fm.group(2)
    return d
def head(g, o):
    out = subprocess.run([CMP, g, o], capture_output=True, text=True, timeout=600)
    txt = out.stdout + out.stderr
    if out.returncode == 0: return None
    m = re.search(r'LHS:\n(.*?)\nRHS:\n(.*)', txt, re.S)
    if not m: return None
    L, R = m.group(1).split('\n'), m.group(2).split('\n')
    norm = lambda s: re.sub(r', id:\d+', '', s)
    Ls, Rs = [norm(x) for x in L[:4000]], [norm(x) for x in R[:4000]]
    sR = set(Rs)
    only_l = [x for x in Ls if x not in sR and x.strip().startswith('|')]
    if not only_l or only_l[0].strip().split(':')[0] != '|vpiDecompile': return None
    gl, ou = block(L), block(R)
    if gl['kind'] != 'constant': return None
    return {'g': gl, 'o': ou}
def gold_from_cmds(d):
    m = re.search(r'golden cache hit (\S+)\)', open(d + '/cmds.txt').read())
    return m.group(1) + '/golden.uhdm' if m else None
jobs = []
allowed = {r['name'] for r in csv.DictReader(open('results/golden_surelog.csv'))}
allowed = {n for n in allowed if not fenced(n)}
for stage in ('surelog', 'uhdm2rtlil'):
    for r in csv.DictReader(open(f'{CTL}/{stage}.csv')):
        if r['status'] != 'CMP_NOTEQUAL': continue
        if fenced(r['name']): continue
        if stage == 'surelog' and r['name'] not in allowed: continue
        ds = [d for d in glob.glob(f"{CTL}/{stage}/{r['mode']}/{r['name']}-*") if os.path.basename(d).rsplit('-', 1)[0] == r['name']]
        if not ds: continue
        g = gold_from_cmds(ds[0]); o = ds[0] + '/slang.uhdm'
        if g and os.path.exists(g) and os.path.exists(o): jobs.append((stage, f"{r['name']}/{r['mode']}", g, o, None))
for r in csv.DictReader(open(f'{CTL}/svtests.csv')):
    if r['status'] != 'DIFFERENT': continue
    d = f"{CTL}/svtests/work/{r['case'][:-3] if r['case'].endswith('.sv') else r['case']}"
    if not os.path.isdir(d): continue
    g = gold_from_cmds(d); o = d + '/slang.uhdm'
    if g and os.path.exists(g) and os.path.exists(o): jobs.append(('svtests', r['case'], g, o, None))
for r in csv.DictReader(open(f'{CTL}/probe.csv')):
    if r['status'] != 'NOT_EQUAL': continue
    rel = r['case']; g = os.path.join(cp.cache_dir(rel), 'golden.uhdm'); o = f'{CTL}/probe/{rel.replace("/", "__")}.uhdm'
    src = None
    for root in ('tests/probe', 'tools/probe'):
        p = os.path.join(root, rel, 'dut.sv')
        if os.path.exists(p): src = p; break
    if os.path.exists(g) and os.path.exists(o): jobs.append(('probe', rel, g, o, src))
print('jobs', len(jobs), flush=True)
with ThreadPoolExecutor(int(os.environ.get("J", "2"))) as ex: res = list(ex.map(lambda j: head(j[2], j[3]), jobs))
def snippet(src, gl):
    if not src or not gl.get('line'): return ''
    try:
        lines = open(src, errors='replace').read().split('\n')
        l1, c1 = map(int, gl['line'].split(':')); l2, c2 = map(int, gl['end'].split(':'))
        if l1 == l2: return lines[l1 - 1][c1 - 1:c2 - 1]
        return (lines[l1 - 1][c1 - 1:] + ' ' + ' '.join(lines[l1:l2 - 1]) + ' ' + lines[l2 - 1][:c2 - 1])[:200]
    except Exception: return ''
rows = []
for j, h in zip(jobs, res):
    if h is None: continue
    rows.append({'stage': j[0], 'row': j[1], 'src': j[4], 'text': snippet(j[4], h['g']), **h})
json.dump(rows, open(OUT + '/rows503.json', 'w'), indent=0)
print('rows', len(rows), collections.Counter(r['stage'] for r in rows))
