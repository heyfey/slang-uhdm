#!/usr/bin/env python3
"""census512.py: first divergence of each sv-tests row named in ROWS (one path per line)
in a check_svtests.py work directory WORK.  DIFFERENT: uhdm-cmp golden vs ours, the LHS
and RHS object kinds and the first |vpi line one block has and the other lacks (LHS =
golden, Surelog v1.88).  STRICT: uhdm-strictcmp's first line.  Usage:
census512.py WORK ROWS OUT.json   (UHDM_CMP and STRICT_CMP set)."""
import os, sys, re, json, subprocess
from concurrent.futures import ThreadPoolExecutor
WORK, ROWS, OUT = sys.argv[1:4]
CMP = os.environ['UHDM_CMP']; SCMP = os.environ['STRICT_CMP']
def kindof(block):
    return next((l.split(':')[0].strip() for l in block if re.match(r'\s*\w+: ', l)), '?')
def objline(block):
    return next((l.strip() for l in block if re.match(r'\s*\\?_?\w+: ', l)), '?')[:90]
def head(g, o):
    out = subprocess.run([CMP, g, o], capture_output=True, text=True, timeout=1200)
    txt = out.stdout + out.stderr
    if out.returncode == 0:
        st = subprocess.run([SCMP, g, o], capture_output=True, text=True, timeout=1200)
        return {'cmp': 'EQUAL', 'strict': (st.stdout + st.stderr).split('\n')[0][:120]}
    m = re.search(r'LHS:\n(.*?)\nRHS:[ \t]*(.*)', txt, re.S)
    if not m: return {'cmp': 'NOTEQUAL', 'head': txt[:100].replace('\n', ' ')}
    L, R = m.group(1).split('\n'), m.group(2).split('\n')
    r = {'cmp': 'NOTEQUAL', 'lhs': kindof(L), 'lobj': objline(L)}
    if R and R[0].startswith('<null>'):
        par = next((L[i + 1].strip()[2:].split(':')[0] for i, l in enumerate(L[:-1]) if l.strip() == '|vpiParent:'), '?')
        r.update(rhs='<null>', field='under ' + par, side='golden-only'); return r
    r.update(rhs=kindof(R), robj=objline(R))
    norm = lambda s: re.sub(r', id:\d+', '', s)
    Ls, Rs = [norm(x) for x in L[:4000]], [norm(x) for x in R[:4000]]
    sL, sR = set(Ls), set(Rs)
    ol = [x for x in Ls if x not in sR and x.strip().startswith('|')]
    orr = [x for x in Rs if x not in sL and x.strip().startswith('|')]
    if ol: r.update(field=ol[0].strip()[:80], side='golden-only')
    elif orr: r.update(field=orr[0].strip()[:80], side='ours-only')
    else: r.update(field='struct/order', side='')
    return r
def one(case):
    d = os.path.join(WORK, case[:-3] if case.endswith('.sv') else case)
    try:
        m = re.search(r'golden cache hit (\S+)\)', open(d + '/cmds.txt').read())
        g = m.group(1) + '/golden.uhdm'; o = d + '/slang.uhdm'
        return case, head(g, o)
    except Exception as e:
        return case, {'cmp': 'ERR', 'head': str(e)[:80]}
rows = [l.strip() for l in open(ROWS) if l.strip()]
with ThreadPoolExecutor(2) as ex: res = dict(ex.map(one, rows))
json.dump(res, open(OUT, 'w'), indent=1)
for c in rows:
    r = res[c]; print(c, '|', r.get('cmp'), '|', r.get('lhs', ''), '->', r.get('rhs', ''), '|', r.get('field', r.get('strict', r.get('head', ''))))
