#!/usr/bin/env python3
"""defstmts.py <uhdm-dump text> — the definition view's (uhdmallModules,
uhdmallInterfaces)
generate-block declaration statements: for every `assignment` whose parent is
a named_begin / begin directly, print `<lhs kind>:<lhs name>-><typespec kind>(<name>)`
and `+rhs` when it carries a right-hand side."""
import re
import sys

lines = open(sys.argv[1]).read().split('\n')
out = []
in_def = False
for i, l in enumerate(lines):
    if l.startswith('|uhdmallModules') or l.startswith('|uhdmallInterfaces'):
        in_def = True
    elif l.startswith('|uhdmtop') or l.startswith('|uhdmallPackages') or l.startswith('|uhdmallClasses'):
        in_def = False
    if not in_def:
        continue
    m = re.match(r'^(\s*)\\_assignment: ', l)
    if not m or i + 2 >= len(lines):
        continue
    if 'named_begin' not in lines[i + 2] and '\\_begin' not in lines[i + 2]:
        continue
    ind = len(m.group(1))
    lhs = ts = ''
    rhs = False
    for j in range(i + 1, min(i + 60, len(lines))):
        lj = lines[j]
        if lj.strip() and len(lj) - len(lj.lstrip()) <= ind and lj.lstrip().startswith('\\_'):
            break
        if not lhs and '|vpiLhs:' in lj:
            k = re.match(r'\s*\\_(\w+): \(([^)]*)\)', lines[j + 1])
            lhs = f'{k.group(1)}:{k.group(2).split(".")[-1]}' if k else lines[j + 1].strip()
        if lhs and not ts and '|vpiActual:' in lj:
            k = re.match(r'\s*\\_(\w+): ?(\(([^)]*)\))?', lines[j + 1])
            ts = f'{k.group(1)}({k.group(3) or ""})' if k else '?'
        if '|vpiRhs:' in lj:
            rhs = True
    out.append(f'{lhs}->{ts}' + ('+rhs' if rhs else ''))
print(' '.join(out))
