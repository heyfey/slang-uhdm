#!/usr/bin/env python3
"""lvread.py <dump>...  For every ref_obj of a uhdm-dump (every listing but the
weaklyReferenced tail) whose name is a loop variable of an enclosing foreach_stmt, print
  <dump> <listing> <ref name>@<loc> innermost-loopvar=<kind>@<loc> actual=<kind>@<loc>|NONE verdict
verdict: LV (binds the innermost declaring loop variable), NONE, OTHER."""
import re
import sys

OBJ = re.compile(r'^( *)\\_(\w+): ?(\(([^)]*)\))?.*?(line:\d+:\d+)?(, endln:\d+:\d+)?$')
FLD = re.compile(r'^( *)\|(\w+):(.*)$')


def parse(path):
    lines = open(path, errors='replace').read().splitlines()
    root = {'kind': 'ROOT', 'fields': {}, 'kids': [], 'ind': -1}
    stack = [root]
    field = None
    section = None
    for l in lines:
        if l.startswith('|uhdm') or l.startswith('\\_weaklyReferenced'):
            section = l.strip()
        m = FLD.match(l)
        if m:
            ind = len(m.group(1))
            while stack[-1]['ind'] >= ind:
                stack.pop()
            field = m.group(2)
            if m.group(3):
                stack[-1]['fields'][field] = m.group(3)
            continue
        m = OBJ.match(l)
        if m:
            ind = len(m.group(1))
            while stack[-1]['ind'] >= ind:
                stack.pop()
            loc = re.search(r'line:(\d+:\d+)', l)
            o = {'kind': m.group(2), 'name': m.group(4) or '', 'loc': loc.group(1) if loc else '',
                 'fields': {}, 'kids': [], 'ind': ind, 'via': field, 'sec': section,
                 'parent': stack[-1]}
            stack[-1]['kids'].append(o)
            stack.append(o)
    return root


def walk(o):
    yield o
    for k in o['kids']:
        yield from walk(k)


def main():
    for p in sys.argv[1:]:
        root = parse(p)
        for o in walk(root):
            if o['kind'] != 'ref_obj' or (o.get('sec') or '').startswith('\\_weakly'):
                continue
            nm = o['fields'].get('vpiName', '')
            act = [k for k in o['kids'] if k['via'] == 'vpiActual']
            a = act[0] if act else None
            lv = None
            up = o['parent']
            while up and up['kind'] != 'ROOT':
                if up['kind'] == 'foreach_stmt':
                    for k in up['kids']:
                        if k['via'] == 'vpiLoopVars' and k['name'].split('.')[-1] == nm:
                            lv = k
                            break
                    if lv:
                        break
                up = up.get('parent')
            if not lv:
                continue
            if a is None:
                v = 'NONE'
            elif a['kind'] == lv['kind'] and a['loc'] == lv['loc']:
                v = 'LV'
            else:
                v = 'OTHER'
            print(p, (o.get('sec') or '?').strip('|:'), f"{nm}@{o['loc']}", f"lv={lv['kind']}@{lv['loc']}",
                  'actual=' + (f"{a['kind']}@{a['loc']}" if a else 'NONE'), v)


if __name__ == '__main__':
    main()
