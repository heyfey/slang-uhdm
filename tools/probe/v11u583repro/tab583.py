#!/usr/bin/env python3
"""tab583.py <cell work dir>... : per cell, the member `width`'s element of
BASE and of DER in every listing (def = the package's definition listing,
elab = its elaborated listing, inst = an instance's param_assign), as golden
(g.el), the base binary (p.el) and the pass (l.el) write it:

  <cell> <leaf> | <listing> BASE g:<obj> p:<obj> | DER g:<obj> p:<obj> l:<obj>

<obj> is the element's object `kind@loc{ts:name->actual}` (the pattern under
the tagged_pattern in an unflattened listing; `T` marks a tagged listing).
Reads the .el files grid583.sh writes."""
import os, re, sys


def split_top(s):
    # split "a(b, c), d" at top-level commas
    out, depth, br, cur = [], 0, 0, ''
    for ch in s:
        if ch == '{':
            br += 1
        elif ch == '}':
            br -= 1
        elif ch == '(' and not br:
            depth += 1
        elif ch == ')' and not br:
            depth -= 1
        if ch == ',' and depth == 0 and not br:
            out.append(cur.strip())
            cur = ''
        else:
            cur += ch
    if cur.strip():
        out.append(cur.strip())
    return out


def kid_open(s):
    br = 0
    for i, ch in enumerate(s):
        if ch == '{':
            br += 1
        elif ch == '}':
            br -= 1
        elif ch == '(' and not br:
            return i
    return -1


def first_elem(rhs):
    # rhs: operation@../op75{..}(e1, e2)
    i = kid_open(rhs)
    if i < 0 or not rhs.startswith('operation'):
        return rhs
    kids = split_top(rhs[i + 1:-1])
    if not kids:
        return '-'
    k = kids[0]
    if k.startswith('tagged_pattern'):
        j = kid_open(k)
        return 'T:' + (k[j + 1:-1] if j >= 0 else k)
    return k


def read(fn):
    out = {}
    if not os.path.exists(fn):
        return out
    for ln in open(fn):
        m = re.match(r'(\S+) (.*?) (BASE|DER) := (.*)$', ln.rstrip('\n'))
        if not m:
            continue
        top, scope, p, rhs = m.groups()
        lst = {'uhdmallPackages': 'def', 'uhdmtopPackages': 'elab', 'uhdmallModules': 'mdef',
               'uhdmtopModules': 'inst'}.get(top, top)
        out.setdefault((lst, p), first_elem(rhs))
    return out


def short(o):
    return re.sub(r'string_typespec', 'str', o.replace('int_typespec', 'int').replace('logic_typespec', 'logic'))


for d in sys.argv[1:]:
    n = os.path.basename(d.rstrip('/'))
    src = open(os.path.join(d, 'src.sv')).read() if os.path.exists(os.path.join(d, 'src.sv')) else ''
    m = re.search(r"BASE = (.*?)(?:;|\)\(output)", src)
    leaf = m.group(1) if m else '?'
    g, p, l = (read(os.path.join(d, f)) for f in ('g.el', 'p.el', 'l.el'))
    for lst in ('def', 'elab', 'mdef', 'inst'):
        if (lst, 'DER') not in g and (lst, 'DER') not in l:
            continue
        print('%s %s | %-4s BASE g:%s p:%s | DER g:%s p:%s l:%s' % (
            n, leaf, lst, short(g.get((lst, 'BASE'), '-')), short(p.get((lst, 'BASE'), '-')),
            short(g.get((lst, 'DER'), '-')), short(p.get((lst, 'DER'), '-')), short(l.get((lst, 'DER'), '-'))))
