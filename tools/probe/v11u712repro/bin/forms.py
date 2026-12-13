#!/usr/bin/env python3
# forms.py <dump> : for every function/task body assignment and every
# cont_assign, print the right side's form: kind span decompile size value
# consttype typespec(actual kind:name:line) and the parent.  One line each,
# keyed by "fn <name> <lhs>" or "ca <scope> <lhs>".
import sys, re

def parse(path):
    root = {'kind': 'ROOT', 'hdr': '', 'props': [], 'kids': [], 'ind': -2}
    stack = [root]
    pending = None  # property name awaiting a node
    for raw in open(path, errors='replace'):
        line = raw.rstrip('\n')
        m = re.match(r'^( *)(\\_|\|)(.*)$', line)
        if not m:
            continue
        ind = len(m.group(1))
        if m.group(2) == '\\_':
            node = {'hdr': m.group(3), 'kind': m.group(3).split(':')[0], 'props': [], 'kids': [], 'ind': ind, 'role': None}
            while stack[-1]['ind'] >= ind:
                stack.pop()
            par = stack[-1]
            # role: last bare property of the parent before this node
            if par['props'] and par['props'][-1][1] is None:
                node['role'] = par['props'][-1][0]
            par['kids'].append(node)
            stack.append(node)
        else:
            while stack[-1]['ind'] >= ind:
                stack.pop()
            body = m.group(3)
            if ':' in body:
                k, v = body.split(':', 1)
                stack[-1]['props'].append((k, v if v != '' else None))
            else:
                stack[-1]['props'].append((body, None))
    return root

def prop(n, k):
    for a, b in n['props']:
        if a == k:
            return b
    return None

def span(n):
    m = re.search(r'line:(\d+:\d+), endln:(\d+:\d+)', n['hdr'])
    return m.group(1) + '-' + m.group(2) if m else '-'

def kid(n, role):
    for c in n['kids']:
        if c['role'] == role:
            return c
    return None

def form(n):
    if n is None:
        return 'NONE'
    k = n['kind']
    s = k + '@' + span(n)
    if k == 'constant':
        val = None
        for a, b in n['props']:
            if re.match(r'^(INT|UINT|HEX|BIN|DEC|OCT|STRING|REAL|SCAL)$', a):
                val = a + ':' + (b or '')
        s += ' dec=%s size=%s %s ct=%s' % (prop(n, 'vpiDecompile'), prop(n, 'vpiSize'), val, prop(n, 'vpiConstType'))
        ts = kid(n, 'vpiTypespec')
        if ts:
            act = kid(ts, 'vpiActual')
            s += ' ts=' + (act['kind'] + '(' + act['hdr'].split(':', 1)[1].strip() + ')' if act else 'unbound')
        else:
            s += ' ts=-'
    elif k in ('ref_obj', 'hier_path'):
        act = kid(n, 'vpiActual')
        s += ' name=%s act=%s' % (prop(n, 'vpiName'), act['kind'] + '@' + span(act) if act else '-')
    elif k == 'operation':
        s += ' op=%s [%s]' % (prop(n, 'vpiOpType'), ', '.join(form(c) for c in n['kids'] if c['role'] == 'vpiOperand'))
    elif k == 'func_call':
        s += ' name=%s' % prop(n, 'vpiName')
    par = kid(n, 'vpiParent')
    s += ' par=' + (par['kind'] if par else '-')
    return s

def walk(n, ctx, out):
    k = n['kind']
    if k in ('function', 'task') and n['role'] != 'vpiParent' and n['kids']:
        nm = prop(n, 'vpiFullName') or prop(n, 'vpiName')
        ctx = ctx + ['fn ' + str(nm)]
    if k in ('module_inst', 'package', 'interface_inst', 'gen_scope') and n['role'] not in ('vpiParent', 'vpiInstance', 'vpiActual') and prop(n, 'vpiFullName'):
        ctx = ['sc ' + prop(n, 'vpiFullName')]
    if k in ('assignment', 'cont_assign', 'return_stmt') and n['role'] not in ('vpiParent',) and n['kids']:
        lhs = kid(n, 'vpiLhs')
        rhs = kid(n, 'vpiRhs') if k != 'return_stmt' else kid(n, 'vpiCondition')
        ln = prop(lhs, 'vpiName') if lhs else 'ret'
        out.append('%s | %s %s <- %s' % (ctx[-1] if ctx else '?', k, ln, form(rhs)))
    for c in n['kids']:
        if c['role'] in ('vpiParent', 'vpiActual', 'vpiInstance', 'vpiTypespec'):
            continue
        walk(c, ctx, out)

out = []
walk(parse(sys.argv[1]), [], out)
pat = sys.argv[2] if len(sys.argv) > 2 else None
for l in out:
    if pat is None or re.search(pat, l):
        print(l)
