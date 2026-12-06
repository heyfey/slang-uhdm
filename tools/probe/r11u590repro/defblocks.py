#!/usr/bin/env python3
"""defblocks.py <golden dump> <our dump> — compares, text for text, every
statement of the definition views' (uhdmallModules, uhdmallInterfaces)
generate-block named_begin / begin (the subtree as uhdm-dump prints it, with
the header of the typespec each declaration binds).  Prints SAME or DIFF and the first differing line pair
(golden first)."""
import re
import sys


def blocks(path):
    lines = open(path).read().split('\n')
    out = []
    in_def = False
    i = 0
    while i < len(lines):
        l = lines[i]
        if l.startswith('|uhdmallModules') or l.startswith('|uhdmallInterfaces'):
            in_def = True
        elif l.startswith('|uhdm') or l.startswith('\\_weakly'):
            in_def = False
        m = re.match(r'^(\s*)\\_(named_begin|begin): ', l)
        if in_def and m and i > 0 and '|vpiStmt:' in lines[i - 1]:
            ind = len(m.group(1))
            j = i + 1
            while j < len(lines) and not (lines[j].strip() and
                                          len(lines[j]) - len(lines[j].lstrip()) <= ind):
                j += 1
            out.append('\n'.join(x[ind:] for x in lines[i:j]))
            i = j
            continue
        i += 1
    return out


def norm(t):
    return re.sub(r'file:\S+', 'file:', t)


g = [norm(b) for b in blocks(sys.argv[1])]
o = [norm(b) for b in blocks(sys.argv[2])]
if g == o:
    print('SAME')
    sys.exit(0)
gl = '\n\n'.join(g).split('\n')
ol = '\n\n'.join(o).split('\n')
for k in range(max(len(gl), len(ol))):
    a = gl[k] if k < len(gl) else '<end>'
    b = ol[k] if k < len(ol) else '<end>'
    if a != b:
        print(f'DIFF @{k}: - {a.strip()} | + {b.strip()}')
        break
