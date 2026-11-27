#!/usr/bin/env python3
"""census549.py (from census510/545): first-divergence census of the surelog and uhdm2rtlil stages of the
control sweep (default /tmp/ctl507, base b0e1e85b8 = pass 507).  For every CMP_NOTEQUAL
row: uhdm-cmp golden vs ours, head reduced to (LHS kind, RHS kind, first |vpi... line of one
block absent from the other, which side has it).  For every STRICT_NOTEQUAL row: the csv's
strict column (first differing field) plus the A/B kinds when STRICT_CMP is set.
LHS is golden (Surelog v1.88).  Rows pass 506 converts are excluded; fenced names are
excluded by word boundary and never printed.
Usage: census510.py OUTDIR [CTL]   (UHDM_CMP set; run from the checkout root)."""
import os, sys, re, csv, glob, subprocess, collections, json
from concurrent.futures import ThreadPoolExecutor
OUT = sys.argv[1]; CTL = sys.argv[2] if len(sys.argv) > 2 else '/tmp/int546'
CMP = os.environ['UHDM_CMP']; assert os.access(CMP, os.X_OK)
SCMP = os.environ.get('STRICT_CMP')
fl = [l for l in open('tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=', 1)[1]))
def fenced(name): return any(re.search(r'\b' + re.escape(f) + r'\b', name) for f in FENCED)
EXCL = set(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'excl549.txt')).read().split())
P506 = set()
def kindof(block):
    return next((l.split(':')[0].strip() for l in block if re.match(r'\s*\w+: ', l)), '?')
def head(g, o):
    out = subprocess.run([CMP, g, o], capture_output=True, text=True, timeout=1200)
    txt = out.stdout + out.stderr
    os.makedirs(OUT + '/raw', exist_ok=True)
    open(OUT + '/raw/' + re.sub(r'\W', '_', o.split('/')[-3] + '__' + o.split('/')[-2]) + '.cmp', 'w').write(txt[:20000])
    if out.returncode == 0: return ('EQUAL', '', '', '')
    m = re.search(r'LHS:\n(.*?)\nRHS:[ \t]*(.*)', txt, re.S)
    if not m: return ('?', '?', txt[:60].replace('\n', ' '), '')
    L, R = m.group(1).split('\n'), m.group(2).split('\n')
    kl = kindof(L)
    if R and R[0].startswith('<null>'):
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
def golden(d):
    gs = glob.glob(d + '/slpp_*/**/*.uhdm', recursive=True)
    if gs: return gs[0]
    m = re.search(r'golden cache hit (\S+)\)', open(d + '/cmds.txt').read())
    return m.group(1) + '/golden.uhdm' if m else None
jobs = []
for stage in ('surelog', 'uhdm2rtlil'):
    for r in csv.DictReader(open(f'{CTL}/{stage}.csv')):
        if r['status'] not in ('CMP_NOTEQUAL', 'STRICT_NOTEQUAL'): continue
        if fenced(r['name']) or r['name'] in EXCL: continue
        ds = [d for d in glob.glob(f"{CTL}/{stage}/{r['mode']}/{glob.escape(r['name'])}-*")
              if re.fullmatch(re.escape(r['name']) + r'-[0-9a-f]+', os.path.basename(d))]
        if not ds: continue
        g = golden(ds[0]); o = ds[0] + '/slang.uhdm'
        if g and os.path.exists(g) and os.path.exists(o):
            jobs.append((stage, r['status'], r['name'], r['mode'], g, o, r['strict']))
print('jobs', len(jobs), flush=True)
def run(j):
    try:
        return head(j[4], j[5]) if j[1] == 'CMP_NOTEQUAL' else strict_head(j[4], j[5], re.sub(r'\(.*', '', j[6].replace('differ:', '')))
    except Exception as e:
        return ('ERR', '', str(e)[:40], '')
with ThreadPoolExecutor(int(os.environ.get('JOBS', '2'))) as ex: res = list(ex.map(run, jobs))
rows = [j[:4] + h for j, h in zip(jobs, res)]
json.dump(rows, open(OUT + '/census_rows.json', 'w'))
print('censused', collections.Counter((r[0], r[1]) for r in rows))
# ---- r11u549: ranked head table
grp = collections.defaultdict(list)
for r in rows: grp[(r[4], r[5], r[6], r[7])].append(r)
ab = {'surelog': 's', 'uhdm2rtlil': 'u'}
md = [f"rows: {len(rows)} ({dict(collections.Counter(r[1] for r in rows))}); heads: {len(grp)}", '',
      '| rank | LHS kind | RHS kind | first differing field | side | rows | tests | surelog / uhdm2rtlil | rows (stage:test/mode) |',
      '|---|---|---|---|---|---|---|---|---|']
for i, (k, rs) in enumerate(sorted(grp.items(), key=lambda kv: (-len(kv[1]), kv[0])), 1):
    rs.sort(key=lambda r: (r[2].lower(), r[3]))
    ns = len(set((r[0], r[2]) for r in rs))
    cs = sum(r[0] == 'surelog' for r in rs)
    f = k[2].replace('|', '\\|')
    md.append(f"| {i} | {k[0]} | {k[1]} | `{f}` | {k[3]} | {len(rs)} | {ns} | {cs} / {len(rs)-cs} | " +
              ', '.join(f"{ab[r[0]]}:{r[2]}/{r[3][0]}" for r in rs) + ' |')
open(OUT + '/census549.md', 'w').write('\n'.join(md) + '\n')
print('heads', len(grp))
