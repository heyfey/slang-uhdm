#!/usr/bin/env python3
"""sel549.py STAGE: names (control csv, judged rows) whose sources contain `function` or `task`;
fenced names dropped by word boundary before any file is opened, never printed."""
import os, re, csv, sys
W = '/tmp/wt_r11u549'; S = os.environ['S']; stage = sys.argv[1]
fl = [l for l in open(W + '/tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=', 1)[1]))
def fenced(s): return any(re.search(r'\b' + re.escape(f) + r'\b', s) for f in FENCED)
root = {'uhdm2rtlil': '/home/heyfey/git-repos/slang-uhdm/third_party/uhdm2rtlil/test'}[stage]
names = sorted({r['name'] for r in csv.DictReader(open(S + f'/{stage}.csv'))
                if r['status'] in ('CMP_EQUAL', 'CMP_NOTEQUAL', 'STRICT_NOTEQUAL') and not fenced(r['name'])})
pat = re.compile(r'\b(function|task)\b')
for n in names:
    d = os.path.join(root, n); hit = False
    if not os.path.isdir(d): continue
    for dp, dns, fns in os.walk(d):
        dns[:] = [x for x in dns if not fenced(x) and x not in ('slpp_all', 'slpp_unit')]
        for fn in fns:
            if fenced(fn) or not fn.endswith(('.sv', '.v', '.svh', '.vh')): continue
            try:
                if pat.search(open(os.path.join(dp, fn), errors='replace').read()): hit = True
            except Exception: pass
            if hit: break
        if hit: break
    if hit: print(n)
