#!/usr/bin/env python3
"""sample.py CTL OUTDIR: seeded random boundary samples from a control sweep's csvs (fenced names
dropped by word boundary, never printed): 300 probe cases, 60 CMP_EQUAL uhdm2rtlil rows, 40 sv-tests
rows; writes anchored --filter regexes and prints only the counts."""
import sys, re, csv, random
CTL, OUT = sys.argv[1], sys.argv[2]
fl = [l for l in open('tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=', 1)[1]))
def ok(n): return not any(re.search(r'\b' + re.escape(f) + r'\b', n) for f in FENCED)
rnd = random.Random(539)
def rows(f): return list(csv.DictReader(open(f'{CTL}/{f}')))
pr = sorted({r[list(r)[0]] for r in rows('probe.csv') if ok(r[list(r)[0]])})
u = sorted({r['name'] for r in rows('uhdm2rtlil.csv') if r['status'] == 'CMP_EQUAL' and ok(r['name'])})
sv = sorted({r[list(r)[0]] for r in rows('svtests.csv') if ok(r[list(r)[0]])})
for tag, pool, n in (('probe', pr, 300), ('u2r', u, 60), ('svt', sv, 40)):
    pick = rnd.sample(pool, n)
    open(f'{OUT}/samp_{tag}.txt', 'w').write('\n'.join(pick) + '\n')
    open(f'{OUT}/filt_{tag}.txt', 'w').write('^(' + '|'.join(re.escape(x) for x in pick) + ')$')
    print(tag, len(pool), n)
