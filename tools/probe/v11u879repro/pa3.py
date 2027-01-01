#!/usr/bin/env python3
"""pa3.py <cell dir> [top|def]: per param_assign (keyed by its Lhs full name) of
the section, golden / base / patched Rhs: kind value size decompile typespec.
A line per param_assign: '=' all three equal, 'N' patched is golden's and base
is not, 'B' base is golden's and patched is not (a break), 'x' none is golden's,
'~' base and patched differ from golden and from each other."""
import re, sys, os

def parse(path, view):
    out = {}
    sec = None
    lines = open(path, errors='replace').read().split('\n')
    n = len(lines)
    for i, l in enumerate(lines):
        if l.startswith('|uhdmallModules:'): sec = 'def'
        elif l.startswith('|uhdmtopModules:'): sec = 'top'
        elif l.startswith('|') and 'uhdm' in l and 'Modules' not in l: sec = 'other'
        m = re.match(r'^(\s*)\\_param_assign: , line:(\d+:\d+)', l)
        if not (m and sec == view):
            continue
        ind = len(m.group(1))
        rec = {}
        lhs = '?'
        j = i + 1
        while j < n:
            lj = lines[j]
            s = len(lj) - len(lj.lstrip())
            if s <= ind:
                break
            t = lj.strip()
            if s == ind + 2 and t.startswith('|vpiLhs:'):
                mm = re.search(r'\((\S+)\)', lines[j + 1])
                lhs = mm.group(1) if mm else lines[j + 1].strip()
            if s == ind + 2 and t.startswith('|vpiRhs:'):
                k = j + 1
                kind = lines[k].strip()
                rec['k'] = re.sub(r'^\\_', '', re.sub(r': .*', '', kind))
                sp = re.search(r'line:(\S+), endln:(\S+)', kind)
                rec['sp'] = sp.group(1) + '-' + sp.group(2) if sp else ''
                kin = len(lines[k]) - len(lines[k].lstrip())
                k += 1
                while k < n:
                    lk = lines[k]
                    sk = len(lk) - len(lk.lstrip())
                    if sk <= kin:
                        break
                    tt = lk.strip()
                    if sk == kin + 2:
                        for f in ('|vpiDecompile:', '|vpiSize:', '|UINT:', '|INT:', '|HEX:', '|BIN:', '|REAL:', '|STRING:', '|DEC:', '|OCT:', '|vpiOpType:', '|vpiName:'):
                            if tt.startswith(f):
                                key = f.strip('|:')
                                key = {'vpiDecompile': 'd', 'vpiSize': 's', 'vpiOpType': 'op', 'vpiName': 'nm'}.get(key, key)
                                rec[key] = tt[len(f):] if key in ('d', 's', 'op', 'nm') else key + ':' + tt[len(f):]
                    if tt.startswith('\\_') and 'typespec' in tt and 'ref_typespec' not in tt and sk == kin + 4:
                        rec['ts'] = re.sub(r':.*', '', tt.lstrip('\\_'))
                    k += 1
            j += 1
        out.setdefault(lhs, []).append(rec)
    return out

def fmt(r):
    if r is None: return '-'
    return ' | '.join(' '.join(f"{k}={v}" if k not in ('k',) else v for k, v in x.items() if k != 'sp') + f" @{x.get('sp','')}" for x in r)

d = sys.argv[1]; view = sys.argv[2] if len(sys.argv) > 2 else 'top'
g, p, q = (parse(os.path.join(d, f + '.dump'), view) for f in 'gpn')
for k in sorted((set(g) | set(p) | set(q)) - {'?'}):
    a, b, c = g.get(k), p.get(k), q.get(k)
    if a == b == c: m = '='
    elif a == c: m = 'N'
    elif a == b: m = 'B'
    elif b == c: m = 'x'
    else: m = '~'
    print(f"{m} {k}\n    G {fmt(a)}" + ("" if m == '=' else f"\n    P {fmt(b)}\n    N {fmt(c)}"))
