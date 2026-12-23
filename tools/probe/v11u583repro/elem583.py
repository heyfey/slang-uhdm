#!/usr/bin/env python3
"""elem583.py <dump> [param ...] : the right side of every param_assign of the
named parameters (default DER BASE), per listing, as one compact line:

  <listing> <param> := kind@loc{ts:<ref name>-><actual kind>@<loc>}(children...)

A constant prints its decompiled value; a reference object (vpiParent,
vpiActual, ...) is never descended.  The listing is the design property the
param_assign hangs under (uhdmallPackages = the definition listing,
uhdmtopPackages = the elaborated listing, uhdmtopModules = an instance) and
the name of the scope.  Reads a uhdm-dump text; prints locations, not paths."""
import re, sys

HDR = re.compile(r'^( *)\\_(\w+): ?(.*)$')
PROP = re.compile(r'^( *)\|(\w+):?(.*)$')
REFP = {'vpiParent', 'vpiActual', 'vpiInstance', 'vpiTypedefAlias',
        'vpiImport', 'vpiLhs', 'vpiDefName', 'vpiTypedef', 'vpiActualTypespec'}
# vpiModule is not a reference here: under a module_inst it holds a child instance


def loc(rest):
    m = re.search(r'line:(\S+), endln:(\S+)', rest)
    return (m.group(1) + '-' + m.group(2)) if m else ''


def tree(path):
    root = {'ind': -10, 'kind': 'ROOT', 'rest': '', 'props': {}, 'kids': [], 'refs': {}}
    stack = [root]
    prevprop = None
    top = None
    for ln in open(path, errors='replace').read().split('\n'):
        m = HDR.match(ln)
        if m:
            ind = len(m.group(1))
            kind, rest = m.group(2), m.group(3)
            while stack[-1]['ind'] >= ind:
                stack.pop()
            if prevprop in REFP:
                stack[-1]['refs'][prevprop] = (kind, rest)
                prevprop = None
                # a reference printed as a node: skip its subtree
                stack.append({'ind': ind, 'kind': '#ref', 'rest': '', 'props': {}, 'kids': [], 'refs': {}})
                continue
            if ind == 0 and prevprop and prevprop.startswith('uhdm'):
                top = prevprop
            node = {'ind': ind, 'kind': kind, 'rest': rest, 'props': {}, 'kids': [], 'refs': {},
                    'via': prevprop, 'top': top if ind > 0 else prevprop}
            if stack[-1]['kind'] != '#ref':
                stack[-1]['kids'].append(node)
            stack.append(node)
            prevprop = None
            continue
        m = PROP.match(ln)
        if m:
            ind = len(m.group(1))
            while stack[-1]['ind'] >= ind:
                stack.pop()
            prevprop = m.group(2)
            if m.group(1) == '' and prevprop.startswith('uhdm'):
                top = prevprop
            stack[-1]['props'][prevprop] = m.group(3)
    return root


def tsof(n):
    for k in n['kids']:
        if k['via'] == 'vpiTypespec' and k['kind'] == 'ref_typespec':
            a = k['refs'].get('vpiActual')
            act = (a[0] + '@' + loc(a[1])) if a else '?'
            nm = re.sub(r'\s*$', '', k['rest'])
            return '{ts:%s->%s}' % (nm, act)
    return ''


def render(n, d=0):
    if d > 12:
        return '...'
    s = n['kind'] + '@' + loc(n['rest'])
    if n['kind'] == 'constant':
        s += '=' + n['props'].get('vpiDecompile', '?')
    if n['kind'] == 'operation':
        s += '/op' + n['props'].get('vpiOpType', '?')
    s += tsof(n)
    kids = [k for k in n['kids'] if k['via'] in ('vpiOperand', 'vpiPattern', 'vpiArgument')]
    if kids:
        s += '(' + ', '.join(render(k, d + 1) for k in kids) + ')'
    return s


def walk(n, scope, top, want, out):
    if n['kind'] in ('package', 'module_inst', 'interface_inst', 'module', 'gen_scope'):
        scope = n['kind'] + ':' + re.sub(r',.*', '', re.sub(r'file:\S+, ', '', n['rest'])).strip()
    if n['kind'] == 'param_assign':
        lhs = n['refs'].get('vpiLhs')
        nm = ''
        if lhs:
            m = re.search(r'\(([^)]*)\)', lhs[1])
            nm = (m.group(1) if m else lhs[1]).split('::')[-1].split('.')[-1]
        if not want or nm in want:
            rhs = [k for k in n['kids'] if k['via'] == 'vpiRhs']
            out.append('%s %s %s := %s' % (top, scope, nm, render(rhs[0]) if rhs else '-'))
        return
    for k in n['kids']:
        walk(k, scope, n.get('top') or top, want, out)


if __name__ == '__main__':
    r = tree(sys.argv[1])
    want = set(sys.argv[2:]) or {'DER', 'BASE'}
    out = []
    for k in r['kids']:
        walk(k, '', k.get('top') or '', want, out)
    seen = set()
    for l in out:
        if l not in seen:
            seen.add(l)
            print(l)
