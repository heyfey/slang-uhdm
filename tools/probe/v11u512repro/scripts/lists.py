#!/usr/bin/env python3
# Row lists with the fenced names removed by word boundary; never prints names.
import os, re, sys, glob
W = '/tmp/wt_v11u512'
OUT = sys.argv[1]
line = [l for l in open(W + '/tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
names = re.findall(r'[A-Za-z0-9_]+', line.split('=', 1)[1])
fre = re.compile(r'\b(' + '|'.join(map(re.escape, names)) + r')\b')
# probe cases holding a law's shape (path filtered before the file is opened)
shapes = {
  'ranged_enum': re.compile(r'enum\b[^;]*?[{,]\s*\w+\s*\[\s*\d+\s*(:\s*\d+\s*)?\]'),
  'iff': re.compile(r'<->'),
  'asgexpr': re.compile(r'\(\s*[\w.\[\]:]+\s*(\+|-|\*|/|%|&|\||\^|<<<|>>>|<<|>>)?=(?!=)'),
  'signed_struct': re.compile(r'(struct|union)\s+packed\s+signed'),
  'idxkey': re.compile(r"'\{\s*[0-9']"),
  'catsel': re.compile(r'\}\s*\[\s*[^\]]+\]'),
  'xzrepl': re.compile(r'\{\s*\d+\s*\{\s*\{?\s*1\'[bB][xXzZ]'),
}
hits = {k: [] for k in shapes}
allp = []
for root in ('tests/probe', 'tools/probe'):
    for p in sorted(glob.glob(W + '/' + root + '/**/dut.sv', recursive=True)):
        rel = os.path.relpath(os.path.dirname(p), W + '/' + root)
        if fre.search(rel):
            continue
        if root == 'tests/probe':
            allp.append(rel)
        if root != 'tests/probe':
            continue
        t = open(p, errors='replace').read()
        for k, r in shapes.items():
            if r.search(t):
                hits[k].append(rel)
os.makedirs(OUT, exist_ok=True)
u = sorted(set(sum(hits.values(), [])))
for k, v in hits.items():
    open(f'{OUT}/probe_{k}.txt', 'w').write('\n'.join(v) + '\n')
open(OUT + '/probe_shape.txt', 'w').write('\n'.join(u) + '\n')
open(OUT + '/probe_shape.re', 'w').write('^(' + '|'.join(re.escape(r) for r in u) + ')$')
open(OUT + '/probe_all.txt', 'w').write('\n'.join(allp) + '\n')
sl = []
for l in list(open(W + '/results/golden_surelog.csv')) + list(open(OUT + '/../ctl/surelog.csv')):
    n = l.split(',')[0]
    if n == 'name' or fre.search(n) or n in sl:
        continue
    sl.append(n)
open(OUT + '/surelog_rows.re', 'w').write('^(' + '|'.join(re.escape(n) for n in sl) + ')$')
open(OUT + '/surelog_rows.txt', 'w').write('\n'.join(sl) + '\n')
print({k: len(v) for k, v in hits.items()}, 'shape_union', len(u), 'probe_all', len(allp), 'surelog_rows', len(sl))
