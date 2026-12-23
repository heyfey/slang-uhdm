#!/usr/bin/env python3
"""refcmp.py <golden.dump> <ours.dump>: list every ref_obj / ref_var whose
vpiActual differs between two uhdm-dump outputs (before the weaklyReferenced
tail).  A reference is keyed by its header (kind, name, line:col) and its
vpiParent header; its actual is the header of the object under its own
vpiActual, or '-' (bare).  Paths (file:) are dropped.  Output: one line per
key whose actual differs: `<key>  golden=<a>  ours=<b>`."""
import re, sys
from collections import defaultdict

def refs(path):
    lines = []
    for l in open(path, errors='replace'):
        if l.startswith('\\_weaklyReferenced'):
            break
        lines.append(l.rstrip('\n'))
    out = defaultdict(list)
    hdr = re.compile(r'^(\s*)\\_(ref_obj|ref_var): (.*)$')
    for i, l in enumerate(lines):
        m = hdr.match(l)
        if not m:
            continue
        ind = len(m.group(1))
        key = m.group(2) + ': ' + re.sub(r'file:[^,]*, ', '', m.group(3))
        par, act = '?', '-'
        j = i + 1
        while j < len(lines):
            s = lines[j]
            lead = len(s) - len(s.lstrip(' '))
            if lead <= ind:
                break
            if lead == ind + 2 and s.strip() == '|vpiParent:' and j + 1 < len(lines):
                par = re.sub(r'file:[^,]*, ', '', lines[j + 1].strip())
            if lead == ind + 2 and s.strip() == '|vpiActual:' and j + 1 < len(lines):
                act = re.sub(r'file:[^,]*, ', '', lines[j + 1].strip())
            j += 1
        out[(key, par)].append(act)
    return out

g, o = refs(sys.argv[1]), refs(sys.argv[2])
n = 0
for k in sorted(set(g) | set(o)):
    a, b = sorted(g.get(k, [])), sorted(o.get(k, []))
    if a != b:
        n += 1
        print(f'{k[0]}  (parent {k[1]})  golden={a}  ours={b}')
sys.exit(1 if n else 0)
