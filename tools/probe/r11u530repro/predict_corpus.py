#!/usr/bin/env python3
"""predict_corpus.py <corpus root> <control csv> <out>: corpus test names whose sources hold a
pass-530 shape.  The fenced names (canaudit.sh FENCED=) are dropped by word boundary inside this
script before any directory is opened, and never printed."""
import csv, os, re, sys, random
root, ctl, out = sys.argv[1:4]
fen = []
for ln in open('/home/heyfey/git-repos/slang-uhdm/tools/probe/r11u107repro/canaudit.sh'):
    if ln.startswith('FENCED='):
        fen = [x for x in re.split(r'[\s"\'|=]+', ln[len('FENCED='):]) if x]
fre = re.compile(r'\b(' + '|'.join(map(re.escape, fen)) + r')\b') if fen else None
rows = {}
for r in csv.DictReader(open(ctl)):
    rows.setdefault(r['name'], []).append(r)
pats = {
 'PD': re.compile(r'\b(parameter|localparam)\b[^;=,()]*\[[^\]]*\b[A-Za-z_]\w*\.[A-Za-z_]\w*'),
 'GI': re.compile(r'\bif\s*\(\s*!?\s*[A-Za-z_]\w*\.[A-Za-z_]\w*'),
 'PV': re.compile(r'\b(parameter|localparam)\b[^;]*?\b\w+\s*=\s*[A-Za-z_]\w*\.[A-Za-z_]\w*\s*[,;)]'),
 'IM': re.compile(r"\bpackage\b[\s\S]*\bparameter\b[^;]*'\{"),
}
hits = {}
for name in rows:
    if fre and fre.search(name):
        continue
    d = os.path.join(root, name)
    if not os.path.isdir(d):
        continue
    src = ''
    for dp, dn, fn in os.walk(d):
        if fre and fre.search(dp):
            continue
        for f in fn:
            if f.endswith(('.sv', '.v', '.svh', '.vh')):
                try: src += open(os.path.join(dp, f), errors='replace').read()
                except OSError: pass
        if len(src) > 4_000_000: break
    if "'{" not in src or 'struct' not in src:
        continue
    t = [k for k, p in pats.items() if p.search(src)]
    if t:
        hits[name] = t
eq = [n for n, rs in rows.items() if n not in hits and not (fre and fre.search(n)) and all(r['status'] == 'CMP_EQUAL' for r in rs)]
random.seed(530)
rnd = random.sample(eq, min(60, len(eq)))
with open(out, 'w') as f:
    for n in sorted(hits): f.write(n + '\t' + ','.join(hits[n]) + '\t' + ' '.join(r['mode'] + ':' + r['status'] for r in rows[n]) + '\n')
with open(out + '.rnd', 'w') as f:
    f.write('\n'.join(rnd) + '\n')
print(len(hits), 'hits', len(rnd), 'random')
