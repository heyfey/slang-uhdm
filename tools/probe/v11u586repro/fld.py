#!/usr/bin/env python3
# fld <dump> [member]: per tagged_pattern of the member, the pattern value summary (object, size, value, type)
import sys, re
L = open(sys.argv[1]).read().split('\n'); M = sys.argv[2] if len(sys.argv) > 2 else 'fld'
ind = lambda s: len(s) - len(s.lstrip(' '))
for i, s in enumerate(L):
    if '\\_tagged_pattern: ,' not in s: continue
    I = ind(s); j = i + 1; blk = []
    while j < len(L) and (ind(L[j]) > I): blk.append(L[j]); j += 1
    if not any(('string_typespec: (%s)' % M) in b for b in blk): continue
    # vpiPattern child
    out = []; on = False
    for b in blk:
        if ind(b) == I + 2 and b.strip().startswith('|vpiPattern'): on = True; continue
        if on and ind(b) == I + 2 and b.strip().startswith('|'): break
        if on:
            t = b.strip()
            if t.startswith('\\_') and ind(b) == I + 2: out.append(re.sub(r', line:\S+, endln:\S+', '', t))
            elif ind(b) == I + 4 and re.match(r'\|(vpiSize|vpiConstType|vpiOpType|vpiDecompile|INT:|UINT:|BIN:|HEX:|DEC:|OCT:|vpiName)', t): out.append(t)
            elif ind(b) == I + 4 and t.startswith('|vpiTypespec'): out.append('ts')
    print(f'{i+1}: ' + ' '.join(out))
