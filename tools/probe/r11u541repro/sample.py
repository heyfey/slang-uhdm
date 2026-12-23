#!/usr/bin/env python3
"""sample.py CONTROL_DIR OUT_DIR: the boundary filters of pass 541 (seed 541).
Writes OUT_DIR/{u_rand,sv_rand,probe_rand}.txt as anchored --filter regexes: 60 random
CMP_EQUAL uhdm2rtlil names, 40 random sv-tests cases, 300 random probe cases plus every
case under r11u510repro, v11u510repro, r11u523repro, v11u523repro, r11u525repro,
v11u525repro.  Fenced names are dropped by word boundary and never printed; prints only
counts.  Run from the checkout root."""
import sys, re, csv, random, os
fl = [l for l in open('tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=', 1)[1]))
def fenced(n): return any(re.search(r'\b' + re.escape(f) + r'\b', n) for f in FENCED)
ctl, out = sys.argv[1], sys.argv[2]
rnd = random.Random(541)
def rows(f): return list(csv.DictReader(open(os.path.join(ctl, f))))
u = sorted({r['name'] for r in rows('uhdm2rtlil.csv') if r['status'] == 'CMP_EQUAL' and not fenced(r['name'])})
us = rnd.sample(u, 60)
sv = sorted({r['case'] for r in rows('svtests.csv') if not fenced(r['case'])})
svs = rnd.sample(sv, 40)
pr = sorted({r['case'] for r in rows('probe.csv') if not fenced(r['case'])})
dirs = ('r11u510repro/', 'v11u510repro/', 'r11u523repro/', 'v11u523repro/', 'r11u525repro/', 'v11u525repro/')
pin = [c for c in pr if c.startswith(dirs)]
rest = [c for c in pr if not c.startswith(dirs)]
ps = sorted(set(rnd.sample(rest, 300)) | set(pin))
w = lambda n, l: open(os.path.join(out, n), 'w').write('^(' + '|'.join(re.escape(x) for x in l) + ')$')
w('u_rand.txt', us); w('sv_rand.txt', svs); w('probe_rand.txt', ps)
print(len(us), len(svs), len(ps), len(pin))
