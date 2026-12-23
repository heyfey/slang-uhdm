#!/usr/bin/env python3
"""scan553.py ROOT...: list dut.sv-like files (fenced names dropped by word boundary
before opening) whose functions return a part-select of a name or write a select Lhs,
and that call a function on a continuous assignment.  Never prints fenced names."""
import os, re, sys
fl = [l for l in open('tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=', 1)[1]))
def fenced(p): return any(re.search(r'\b' + re.escape(f) + r'\b', p) for f in FENCED)
ret = re.compile(r'\breturn\s+\w+\s*\[[^\]]*(:|\+:|-:)[^\]]*\]\s*;')
wr = re.compile(r'^\s*\w+\s*\[[^\]]+\]\s*=[^=]', re.M)
fn = re.compile(r'\bfunction\b(.*?)\bendfunction\b', re.S)
for root in sys.argv[1:]:
    for dp, dn, fs in os.walk(root):
        dn[:] = [d for d in dn if not fenced(os.path.join(dp, d))]
        for f in fs:
            p = os.path.join(dp, f)
            if not f.endswith(('.sv', '.v')) or fenced(p): continue
            try: t = open(p, errors='replace').read()
            except Exception: continue
            if 'assign' not in t: continue
            hit = any(ret.search(b) or wr.search(b) for b in fn.findall(t))
            if hit: print(p)
