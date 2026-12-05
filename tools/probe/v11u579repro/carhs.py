#!/usr/bin/env python3
"""carhs.py <uhdm-dump text> — print, for every cont_assign of the dump
(definition and elaborated views), its Rhs object's own fields (value,
decompile, size, line/column, typespec actual, parent), one block per
assignment, in dump order.  Used to compare golden and ours field by field."""
import re
import sys

lines = open(sys.argv[1], errors='replace').read().split('\n')
out = []
for i, l in enumerate(lines):
    m = re.match(r'^(\s*)\|vpiRhs:$', l)
    if not m:
        continue
    ind = len(m.group(1))
    # owner line: the nearest preceding '\_cont_assign' at indent ind-2
    own = None
    for j in range(i - 1, max(0, i - 400), -1):
        if re.match(r'^\s*\\_cont_assign:', lines[j]) and len(lines[j]) - len(lines[j].lstrip()) == ind - 2:
            own = lines[j].strip()
            break
        if re.match(r'^\s*\\_', lines[j]) and len(lines[j]) - len(lines[j].lstrip()) < ind - 2:
            break
    if own is None:
        continue
    blk = [own, '  ' + lines[i + 1].strip()]
    k = i + 2
    while k < len(lines):
        s = lines[k]
        si = len(s) - len(s.lstrip())
        if si <= ind:
            break
        if si == ind + 2 or 'vpiActual' in lines[k - 1] or s.strip().startswith('\\_logic_typespec') or s.strip().startswith('\\_bit_typespec'):
            blk.append('    ' + s.strip())
        k += 1
    out.append('\n'.join(blk))
print('\n'.join(re.sub(r'file:[^ ,]*/', 'file:', b) for b in out))
