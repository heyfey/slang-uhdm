#!/usr/bin/env python3
"""cas.py <dump>... : one line per cont_assign object (not parent refs):
   lhs-fullname | line | rhs kind | value | size | consttype | ts-name -> ts-actual.
Several dumps: printed side by side keyed by (lhs, line) (golden first)."""
import re, sys

def parse(path):
    L = open(path, errors='replace').read().split('\n')
    out = {}
    for i, l in enumerate(L):
        m = re.match(r'^(\s*)\\_cont_assign: , line:(\d+):(\d+)', l)
        if not m:
            continue
        ind = len(m.group(1))
        nxt = L[i + 1] if i + 1 < len(L) else ''
        if not re.match(r'^\s*\|vpi', nxt):
            continue
        if len(nxt) - len(nxt.lstrip()) != ind + 2:
            continue
        blk = []
        for k in range(i + 1, len(L)):
            s = L[k]
            si = len(s) - len(s.lstrip())
            if s.strip() and si <= ind:
                break
            blk.append(s)
        rhs = lhs = '?'
        val = size = ct = ts = ''
        for k, s in enumerate(blk):
            t = s.strip()
            if t == '|vpiRhs:' and rhs == '?':
                r = blk[k + 1].strip()
                rhs = r.split(',')[0]
                rind = len(blk[k + 1]) - len(blk[k + 1].lstrip())
                for s2 in blk[k + 2:]:
                    i2 = len(s2) - len(s2.lstrip())
                    if s2.strip() and i2 <= rind:
                        break
                    t2 = s2.strip()
                    if i2 == rind + 2:
                        if re.match(r'\|(BIN|UINT|HEX|INT|DEC|OCT|STRING|REAL):', t2) and not val:
                            val = t2[1:]
                        if t2.startswith('|vpiSize:') and not size:
                            size = t2[9:]
                        if t2.startswith('|vpiConstType:'):
                            ct = t2[14:]
                        if t2.startswith('\\_ref_typespec:') and not ts:
                            ts = t2[len('\\_ref_typespec: '):]
                    if ts and '->' not in ts and t2.startswith('\\_') and not t2.startswith('\\_ref_typespec') and not t2.startswith('\\_constant') and i2 == rind + 4:
                        ts += ' -> ' + t2[2:].split(', line')[0] + (' @' + t2.split('line:')[1].split(',')[0] if 'line:' in t2 else '')
            if t == '|vpiLhs:':
                lhs = blk[k + 1].strip().split(', line')[0]
        key = (lhs, m.group(2) + ':' + m.group(3))
        out.setdefault(key, []).append('%s %s s=%s ct=%s ts=[%s]' % (rhs, val, size, ct, ts))
    return out

ds = [parse(p) for p in sys.argv[1:]]
keys = []
for d in ds:
    for k in d:
        if k not in keys:
            keys.append(k)
filt = None
for k in keys:
    if 'work@top' not in k[0] and len(ds) > 1 and not any('work@' in k[0] and '.' in k[0].split('work@')[1].split(')')[0] for _ in [0]):
        pass
    vals = [' ;; '.join(d.get(k, ['-'])) for d in ds]
    same = all(v == vals[0] for v in vals)
    print(('= ' if same else '! ') + k[0] + ' @' + k[1])
    if not same:
        for n, v in zip('GBP', vals):
            print('    ' + n + ': ' + v)
