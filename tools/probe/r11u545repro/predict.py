#!/usr/bin/env python3
"""predict.py REGEX: list uhdm2rtlil test names whose dut.sv matches REGEX (fenced names
dropped by word boundary before any file is opened; never printed). Run from the checkout root."""
import sys, re, os, csv
fl = [l for l in open('tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=', 1)[1]))
def fenced(n): return any(re.search(r'\b' + re.escape(f) + r'\b', n) for f in FENCED)
rx = re.compile(sys.argv[1], re.M)
names = sorted({r['name'] for r in csv.DictReader(open(sys.argv[2]))} )
root = '/home/heyfey/git-repos/slang-uhdm/third_party/uhdm2rtlil/test'
for n in names:
    if fenced(n): continue
    p = os.path.join(root, n, 'dut.sv')
    if not os.path.isfile(p): continue
    if rx.search(open(p, errors='replace').read()): print(n)
