#!/usr/bin/env python3
"""hp.py <dump>: for every hier_path `q.<m>` before the weaklyReferenced tail,
the kind of its LAST path element, and that element's actual ('-' bare)."""
import re, sys
L = []
for l in open(sys.argv[1], errors='replace'):
    if l.startswith('\\_weaklyReferenced'): break
    L.append(l.rstrip('\n'))
out = []
for i, l in enumerate(L):
    m = re.match(r'^(\s*)\\_hier_path: \((\w+\.\w+)\)', l)
    if not m: continue
    ind = len(m.group(1)); elems = []
    j = i + 1
    while j < len(L):
        s = L[j]; lead = len(s) - len(s.lstrip(' '))
        if lead <= ind: break
        if lead == ind + 2 and s.strip() == '|vpiActual:':
            h = L[j + 1].strip()
            km = re.match(r'\\_(\w+): \(([^)]*)\)', h)
            act = '-'
            k = j + 2
            while k < len(L):
                t = L[k]; ld = len(t) - len(t.lstrip(' '))
                if ld <= lead: break
                if ld == lead + 2 and t.strip() == '|vpiActual:':
                    a = re.match(r'\\_(\w+): \(([^)]*)\)', L[k + 1].strip()); act = a.group(1) if a else '?'
                    break
                k += 1
            if km: elems.append(f'{km.group(1)}>{act}')
        j += 1
    if elems: out.append(elems[-1])
print(' '.join(out) if out else 'NONE')
