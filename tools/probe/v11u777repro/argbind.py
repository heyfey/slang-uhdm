#!/usr/bin/env python3
"""argbind.py <cell dir>: every argument reference of a method call (a ref_obj
or select whose vpiParent is a method_func_call / method_task_call) in
g.dump, p.dump and n.dump, with the object its vpiActual names; prints one
line per distinct (argument full name, line:col) with golden / base /
patched bindings, and marks rows where patched differs from golden (X) or
where patched moved (M)."""
import re, sys, collections
KINDS = ('ref_obj', 'bit_select', 'part_select', 'indexed_part_select', 'var_select')
def args(path):
    out = collections.defaultdict(list)
    lines = open(path).read().splitlines()
    for i, l in enumerate(lines):
        m = re.match(r'^(\s*)\\_(\w+): \(([^)]*)\), line:(\d+):(\d+)', l)
        if not m or m.group(2) not in KINDS:
            continue
        ind = len(m.group(1))
        par = act = None
        j = i + 1
        while j < len(lines):
            s = lines[j]
            k = len(s) - len(s.lstrip())
            if k <= ind:
                break
            if k == ind + 2 and s.strip() == '|vpiParent:':
                par = lines[j + 1].strip().split(':')[0]
            if k == ind + 2 and s.strip() == '|vpiActual:':
                act = re.sub(r', line:.*', '', lines[j + 1].strip())
            j += 1
        if par not in ('\\_method_func_call', '\\_method_task_call'):
            continue
        out[(m.group(3), m.group(4) + ':' + m.group(5))].append(act or '-')
    return out
d = sys.argv[1]
G, P, N = (args(f'{d}/{x}.dump') for x in 'gpn')
for k in sorted(set(G) | set(P) | set(N)):
    g, p, n = (sorted(X.get(k, [])) for X in (G, P, N))
    flag = ('X' if n != g else ' ') + ('M' if n != p else ' ')
    print(flag, k[0], k[1], '| g:', g, '| p:', p, '| n:', n)
