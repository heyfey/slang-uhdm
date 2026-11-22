#!/usr/bin/env python3
# Writes row lists with the fenced names removed by word boundary; never prints names.
import os, re, sys, glob
W = '/tmp/wt_v11u511'
S = os.path.dirname(os.path.abspath(__file__))
line = [l for l in open(W + '/tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
names = re.findall(r'[A-Za-z0-9_]+', line.split('=', 1)[1])
fre = re.compile(r'\b(' + '|'.join(map(re.escape, names)) + r')\b')
# probe: filter the path first, then open
pr = []
for p in sorted(glob.glob(W + '/tests/probe/**/dut.sv', recursive=True)):
    rel = os.path.relpath(os.path.dirname(p), W + '/tests/probe')
    if fre.search(rel):
        continue
    t = open(p, errors='replace').read()
    if re.search(r'union|tagged|matches|&&&', t):
        pr.append(rel)
open(S + '/probe_kw.txt', 'w').write('\n'.join(pr) + '\n')
open(S + '/probe_kw.re', 'w').write('^(' + '|'.join(re.escape(r) for r in pr) + ')$')
# surelog suite from the committed baseline, fenced removed
sl = []
for l in list(open(W + '/results/golden_surelog.csv')) + list(open(S + '/ctl/surelog.csv')):
    n = l.split(',')[0]
    if n == 'name' or fre.search(n) or n in sl:
        continue
    sl.append(n)
open(S + '/surelog_rows.re', 'w').write('^(' + '|'.join(re.escape(n) for n in sl) + ')$')
print('probe_kw', len(pr), 'surelog_rows', len(sl), 'fenced_dropped', sum(1 for l in open(W + '/results/golden_surelog.csv') if fre.search(l.split(",")[0]))//2)
