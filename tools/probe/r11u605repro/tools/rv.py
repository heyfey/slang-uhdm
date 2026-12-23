#!/usr/bin/env python3
"""rv.py <dump> <name>: every ref_obj/ref_var named <name> (last component),
before the weaklyReferenced tail: `line:col actual` (actual '-' when bare)."""
import re, sys
name = sys.argv[2]
lines = []
for l in open(sys.argv[1], errors='replace'):
    if l.startswith('\\_weaklyReferenced'): break
    lines.append(l.rstrip('\n'))
hdr = re.compile(r'^(\s*)\\_(ref_obj|ref_var): \(([^)]*)\)(.*)$')
res = []
for i, l in enumerate(lines):
    m = hdr.match(l)
    if not m or m.group(3).split('::')[-1].split('.')[-1] != name: continue
    ind = len(m.group(1)); loc = re.search(r'line:(\d+:\d+)', m.group(4))
    act = '-'
    for j in range(i + 1, len(lines)):
        s = lines[j]; lead = len(s) - len(s.lstrip(' '))
        if lead <= ind: break
        if lead == ind + 2 and s.strip() == '|vpiActual:':
            a = lines[j + 1].strip(); a = re.sub(r', file:[^,]*', '', a); a = re.sub(r'\\_', '', a)
            act = re.sub(r', line:.*', '', a); break
    res.append(f'{loc.group(1) if loc else "?"}={act}')
print(' '.join(res))
