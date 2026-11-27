#!/usr/bin/env python3
"""scan549.py: name the uhdm2rtlil / Surelog rows whose sources hold a function body with an
unbased-unsized '0/'1 assignment to a select/member Lhs or inside an if/case arm (fill laws),
or a module function local typed through an interface typedef (G).  Fenced names are dropped
by word boundary before any file is opened and never printed."""
import os, re, csv, sys, glob
W = '/tmp/wt_r11u549'
fl = [l for l in open(W + '/tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=', 1)[1]))
def fenced(s): return any(re.search(r'\b' + re.escape(f) + r'\b', s) for f in FENCED)
S = os.environ['S']
roots = {'uhdm2rtlil': '/home/heyfey/git-repos/slang-uhdm/third_party/uhdm2rtlil/test',
         'surelog': '/home/heyfey/git-repos/slang-uhdm/third_party/Surelog/tests'}
fill = re.compile(r"(\w+\s*(\[[^\]]*\]|\.\w+)[^=;]*|\b(if|else|case|default|\w+\s*:)\b[^;]*?\w+)\s*=\s*'[01xXzZ]\s*;")
func = re.compile(r'\bfunction\b(.*?)\bendfunction\b', re.S)
ift = re.compile(r'\btypedef\s+\w+\.\w+\s+\w+\s*;')
for stage, root in roots.items():
    names = sorted({r['name'] for r in csv.DictReader(open(S + f'/{stage}.csv'))
                    if r['status'] in ('CMP_EQUAL', 'CMP_NOTEQUAL', 'STRICT_NOTEQUAL')})
    for n in names:
        if fenced(n): continue
        d = os.path.join(root, n)
        if not os.path.isdir(d): continue
        hitF = hitG = False
        for dp, dns, fns in os.walk(d):
            dns[:] = [x for x in dns if not fenced(x)]
            for fn in fns:
                if fenced(fn) or not fn.endswith(('.sv', '.v', '.svh', '.vh')): continue
                try: t = open(os.path.join(dp, fn), errors='replace').read()
                except Exception: continue
                for m in func.finditer(t):
                    if fill.search(m.group(1)): hitF = True
                if ift.search(t): hitG = True
        if hitF or hitG: print(stage, n, 'F' if hitF else '-', 'G' if hitG else '-')
