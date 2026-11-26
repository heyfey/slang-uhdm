#!/usr/bin/env python3
"""sample.py CTLDIR OUTDIR: the boundary filters of pass 544 from a control sweep's csvs.
Writes OUTDIR/{probe_rand,probe_pat,u_rand,sv_rand}.txt (anchored --filter regexes);
fenced names are dropped by word boundary BEFORE any file is opened and never printed.
probe_pat: probe cases whose dut.sv holds a positional pattern, a cast in an instance
connection, or a function declared in a generate block.  Prints only counts.  Run from
the checkout root."""
import sys, re, csv, random, os
fl = [l for l in open('tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=', 1)[1]))
def fenced(n): return any(re.search(r'\b' + re.escape(f) + r'\b', n) for f in FENCED)
ctl, out = sys.argv[1], sys.argv[2]
os.makedirs(out, exist_ok=True)
rnd = random.Random(544)
def rows(f): return list(csv.DictReader(open(os.path.join(ctl, f))))
def rx(names): return '^(' + '|'.join(re.escape(n) for n in sorted(names)) + ')$'
pr = [r for r in rows('probe.csv') if not fenced(r['case'])]
pick = rnd.sample([r['case'] for r in pr], 300)
open(os.path.join(out, 'probe_rand.txt'), 'w').write(rx(pick))
pat = re.compile(r"=\s*'\{\s*[^}'d]|\.\w+\s*\(\s*\w+'\(|\bfunction\b")
hits = []
for r in pr:
    c = r['case']
    p = os.path.join('tests/probe', c, 'dut.sv')
    if not os.path.isfile(p):
        continue
    t = open(p, errors='replace').read()
    gen = re.search(r'\b(begin\s*:\s*\w+|generate)\b[\s\S]*\bfunction\b', t) is not None
    if re.search(r"=\s*'\{", t) or re.search(r"\(\s*[\w\[\]]+'\(", t) or gen:
        hits.append(c)
open(os.path.join(out, 'probe_pat.txt'), 'w').write(rx(hits))
ur = [r['name'] for r in rows('uhdm2rtlil.csv') if r['status'] == 'CMP_EQUAL' and not fenced(r['name'])]
open(os.path.join(out, 'u_rand.txt'), 'w').write(rx(rnd.sample(sorted(set(ur)), 60)))
sv = [r['case'] for r in rows('svtests.csv') if r['status'] in ('EQUAL', 'CMP_EQUAL', 'STRICT_NOTEQUAL', 'CMP_NOTEQUAL') and not fenced(r['case'])]
svs = sorted(set(sv))
open(os.path.join(out, 'sv_rand.txt'), 'w').write(rx(rnd.sample(svs, min(40, len(svs)))))
print('probe_rand 300 probe_pat', len(hits), 'u_rand 60 sv_rand', min(40, len(svs)))
