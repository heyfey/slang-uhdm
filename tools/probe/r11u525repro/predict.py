#!/usr/bin/env python3
"""predict.py OUTDIR : name the Surelog-suite and uhdm2rtlil tests whose sources carry
the shapes pass 525's laws read (fenced tests excluded by word boundary before any
file is opened; their names are never printed)."""
import os, re, sys, csv, glob
MAIN = '/home/heyfey/git-repos/slang-uhdm'
out = sys.argv[1]
fence_src = open(MAIN + '/tools/probe/r11u107repro/canaudit.sh').read()
m = re.search(r'^FENCED=["\']?([^"\'\n]*)', fence_src, re.M)
fenced = m.group(1).split() if m else None
if not fenced:
    sys.exit('no fence list')
fre = re.compile(r'\b(' + '|'.join(map(re.escape, fenced)) + r')\b')
PAT = {
  'pkgUnpacked': re.compile(r'^\s*(input\s+|output\s+|inout\s+)?\w+::\w+\s+\w+\s*\[', re.M),
  'pkgAlias':    re.compile(r'typedef\s+\w+(::\w+)?\s+\w+\s*;'),
  'varKw':       re.compile(r'^\s*var\s+', re.M),
  'wirePa':      re.compile(r'\bwire\s+(\w+::)?\w+\s*\[[^\]]*\]\s*\w+'),
  'genBlock':    re.compile(r'\bgenerate\b|\bbegin\s*:'),
  'tdChain':     re.compile(r'typedef\s+\w+\s*\[[^\]]*\]'),
}
def scan(files):
    hits = set()
    for f in files:
        if fre.search(f):
            continue
        try:
            t = open(f, errors='replace').read()
        except OSError:
            continue
        for k, p in PAT.items():
            if p.search(t):
                hits.add(k)
    return hits
res = {}
names = []
with open(MAIN + '/results/golden_surelog.csv') as f:
    for r in csv.DictReader(f):
        if not fre.search(r['name']) and r['name'] not in names:
            names.append(r['name'])
for n in names:
    d = MAIN + '/third_party/Surelog/tests/' + n
    if fre.search(d) or not os.path.isdir(d):
        continue
    fs = [p for p in glob.glob(d + '/**/*', recursive=True)
          if p.endswith(('.sv', '.v', '.svh', '.vh')) and not fre.search(p)]
    h = scan(fs)
    if h:
        res[('surelog', n)] = h
ud = MAIN + '/third_party/uhdm2rtlil/test'
for n in sorted(os.listdir(ud)):
    if fre.search(n) or not os.path.isdir(os.path.join(ud, n)):
        continue
    fs = [os.path.join(ud, n, x) for x in os.listdir(os.path.join(ud, n))
          if x.endswith(('.sv', '.v'))]
    h = scan(fs)
    if h:
        res[('uhdm2rtlil', n)] = h
os.makedirs(out, exist_ok=True)
with open(out + '/predict.csv', 'w') as f:
    w = csv.writer(f)
    for (c, n), h in sorted(res.items()):
        w.writerow([c, n, '+'.join(sorted(h))])
from collections import Counter
cnt = Counter((c, k) for (c, n), h in res.items() for k in h)
for k, v in sorted(cnt.items()):
    print(k, v)
