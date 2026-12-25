#!/usr/bin/env python3
# tags.py <dump> <line:col>...: in the definition listing (uhdmallModules and
# uhdmallInterfaces), for each definition, whether the param_assign at that
# place holds tagged patterns (T) or not (F).
import sys, re
L = open(sys.argv[1], errors='replace').read().split('\n')
want = sys.argv[2:]
sec = ''; mod = ''; res = []
i = 0
while i < len(L):
    l = L[i]
    m = re.match(r'^\|(\w+):', l)
    if m: sec = m.group(1)
    if sec in ('uhdmallModules', 'uhdmallInterfaces'):
        m = re.match(r'^\\_(\w+): (\S+)', l)
        if m: mod = m.group(2)
        m = re.match(r'^(  )\\_param_assign: , line:(\d+:\d+)', l)
        if m and m.group(2) in want:
            ind = 2; j = i + 1; t = 0
            while j < len(L) and (len(L[j]) - len(L[j].lstrip(' ')) > ind):
                if '\\_tagged_pattern' in L[j]: t += 1
                j += 1
            res.append('%s@%s=%s' % (mod, m.group(2), 'T' if t else 'F'))
    i += 1
print(' '.join(res))
