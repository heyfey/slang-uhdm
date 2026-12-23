#!/usr/bin/env python3
"""ichain.py <cell dir> [g n p]: every reached operation parented at a bit_select or hier_path, with
its line:col and the chain of ancestor kinds up to the first module_inst/gen_scope/function."""
import sys, os, re
w = sys.argv[1]
which = sys.argv[2:] or ['g', 'n']
rx = re.compile(r"^([RU]) (\d+) (\S+) '(.*?)' (\d+:\d+) \^(\S+) (\S+)(?: '(.*)')?$")
for b in which:
    objs = {}
    for l in open(os.path.join(w, b + '.ow')):
        m = rx.match(l.rstrip('\n'))
        if not m:
            continue
        st, i, k, nm, lc, pid, pk, pn = m.groups()
        objs[(k, i)] = (st, k, nm, lc, pid, pk)
    out = []
    for _, (st, k, nm, lc, pid, pk) in objs.items():
        if st != 'R' or k != 'operation' or pk not in ('bit_select', 'hier_path'):
            continue
        chain = []
        j = (pk, pid)
        while j in objs and len(chain) < 12:
            o = objs[j]
            chain.append(o[1] + ('(' + o[2] + ')' if o[1] in ('module_inst', 'gen_scope', 'function', 'hier_path', 'bit_select') else ''))
            if o[1] in ('module_inst', 'gen_scope', 'function', 'interface_inst'):
                break
            j = (o[5], o[4])
        out.append(f'{lc} ' + ' < '.join(chain))
    print('==', b)
    for x in sorted(out):
        print('  ', x)
