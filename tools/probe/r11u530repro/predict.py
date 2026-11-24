#!/usr/bin/env python3
"""predict.py <probe root> <control probe csv> <out>: probe cases whose source has a pass-530 shape.
Fenced names are read from canaudit.sh's FENCED= line inside this script, matched by word
boundary against each path BEFORE the file is opened, and never printed."""
import csv, os, re, sys, random
root, ctl, out = sys.argv[1:4]
fen = []
for ln in open('/home/heyfey/git-repos/slang-uhdm/tools/probe/r11u107repro/canaudit.sh'):
    if ln.startswith('FENCED='):
        fen = [x for x in re.split(r'[\s"\'|=]+', ln[len('FENCED='):]) if x]
fre = re.compile(r'\b(' + '|'.join(map(re.escape, fen)) + r')\b') if fen else None
rows = {r['case']: r for r in csv.DictReader(open(ctl))}
pats = {
 'PD': re.compile(r'\b(parameter|localparam)\b[^;=,()]*\[[^\]]*\b[A-Za-z_]\w*\.[A-Za-z_]\w*'),
 'GI': re.compile(r'\bif\s*\(\s*!?\s*[A-Za-z_]\w*\.[A-Za-z_]\w*'),
 'PV': re.compile(r'\b(parameter|localparam)\b[^;]*?\b\w+\s*=\s*[A-Za-z_]\w*\.[A-Za-z_]\w*\s*[,;)]'),
 'IM': re.compile(r'\bimport\b'),
}
need_struct = re.compile(r'\bstruct\b')
need_pat = re.compile(r"'\{")
hits = {}
for case in rows:
    if fre and fre.search(case):
        continue
    d = os.path.join(root, case)
    try:
        src = ''.join(open(os.path.join(d, f), errors='replace').read() for f in os.listdir(d) if f.endswith(('.sv', '.v', '.svh')))
    except OSError:
        continue
    if not (need_struct.search(src) and need_pat.search(src)):
        continue
    t = [k for k, p in pats.items() if p.search(src)]
    if t and t != ['IM']:
        hits[case] = t
    elif t == ['IM'] and re.search(r"package\b[\s\S]*parameter\b[^;]*'\{", src):
        hits[case] = t
random.seed(530)
pool = [c for c in rows if c not in hits and not (fre and fre.search(c))]
rnd = random.sample(pool, 300)
with open(out, 'w') as f:
    for c in sorted(hits): f.write(c + '\t' + ','.join(hits[c]) + '\n')
with open(out + '.rnd', 'w') as f:
    for c in rnd: f.write(c + '\n')
from collections import Counter
print(len(hits), 'candidates', Counter(k for v in hits.values() for k in v))
