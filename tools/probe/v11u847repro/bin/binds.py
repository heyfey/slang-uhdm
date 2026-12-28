#!/usr/bin/env python3
# binds.py <dump> [name]: every ref_typespec whose parent is named <name> (default dv):
#   <top section> <parent kind> <parent name> -> <actual kind> <actual name> <line>
# reached part only (the weaklyReferenced tail is cut).
import sys, re
name = sys.argv[2] if len(sys.argv) > 2 else 'dv'
hdr = re.compile(r'^( *)\\_([A-Za-z_]+): ?(.*)$')
fld = re.compile(r'^( *)\|([A-Za-z]+):?(.*)$')
L = open(sys.argv[1], errors='replace').read().split('\n')
sec = ''
nm_re = re.compile(r'\((?:[^()]*\.)?%s\)' % re.escape(name))
out = []
for i, l in enumerate(L):
    m = fld.match(l)
    if m and len(m.group(1)) == 0: sec = m.group(2)
    m = hdr.match(l)
    if not m: continue
    if m.group(2) == 'weaklyReferenced': break
    if m.group(2) != 'ref_typespec': continue
    ind = len(m.group(1))
    par = act = None
    j = i + 1
    while j < len(L):
        f = fld.match(L[j])
        h = hdr.match(L[j])
        if f and len(f.group(1)) <= ind: break
        if h and len(h.group(1)) <= ind: break
        if f and len(f.group(1)) == ind + 2 and f.group(2) in ('vpiParent', 'vpiActual'):
            h2 = hdr.match(L[j + 1]) if j + 1 < len(L) else None
            if h2:
                txt = '%s %s' % (h2.group(2), re.sub(r', (file|endln):.*$', '', h2.group(3)))
                txt = re.sub(r'file:\S*', '', txt)
                if f.group(2) == 'vpiParent': par = txt
                else: act = txt
        j += 1
    if par and nm_re.search(par):
        out.append('%s | %s -> %s' % (sec, par, act))
for o in sorted(out): print(o)
