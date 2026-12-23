#!/usr/bin/env python3
"""ctyped.py <dump> : one line per constant that has a vpiTypespec:
<ancestor path> | constant <loc> | ref <name> fullname=<fn> parent=<parent> -> <actual header>
Reads a uhdm-dump text; prints nothing of the source text beyond locations."""
import re, sys

HDR = re.compile(r'^( *)\\_(\w+): ?(.*)$')
PROP = re.compile(r'^( *)\|(\w+):?(.*)$')


def parse(path):
    lines = open(path, errors='replace').read().split('\n')
    stack = []  # (indent, kind, rest)
    out = []
    prevprop = None
    cur_const = None  # dict
    i = 0
    n = len(lines)
    while i < n:
        ln = lines[i]
        m = HDR.match(ln)
        if m:
            ind = len(m.group(1))
            kind, rest = m.group(2), m.group(3)
            if prevprop in ('vpiParent', 'vpiActual', 'vpiInstance', 'vpiModule', 'vpiTypedefAlias', 'vpiImport'):
                # a reference: record on the current object
                if stack:
                    stack[-1][3][prevprop] = kind + ' ' + rest
                prevprop = None
                i += 1
                continue
            while stack and stack[-1][0] >= ind:
                stack.pop()
            stack.append([ind, kind, rest, {}])
            prevprop = None
            i += 1
            continue
        m = PROP.match(ln)
        if m:
            ind = len(m.group(1))
            while stack and stack[-1][0] >= ind:
                stack.pop()
            prevprop = m.group(2)
            if stack:
                stack[-1][3].setdefault('_props', {})[m.group(2)] = m.group(3)
            # when a ref_typespec under a constant finishes we emit lazily below
            i += 1
            continue
        i += 1
    return


def run(path):
    lines = open(path, errors='replace').read().split('\n')
    stack = []
    prevprop = None
    recs = []
    for ln in lines:
        m = HDR.match(ln)
        if m:
            ind = len(m.group(1))
            kind, rest = m.group(2), m.group(3)
            if prevprop in ('vpiParent', 'vpiActual', 'vpiInstance', 'vpiModule'):
                if stack:
                    stack[-1]['refs'][prevprop] = kind + ' ' + rest
                prevprop = None
                continue
            while stack and stack[-1]['ind'] >= ind:
                stack.pop()
            node = {'ind': ind, 'kind': kind, 'rest': rest, 'refs': {}, 'props': {},
                    'via': prevprop, 'anc': [(s['kind'], s['rest']) for s in stack]}
            stack.append(node)
            if kind == 'ref_typespec' and len(stack) >= 2 and stack[-2]['kind'] == 'constant' and prevprop == 'vpiTypespec':
                recs.append((stack[-2], node))
            prevprop = None
            continue
        m = PROP.match(ln)
        if m:
            ind = len(m.group(1))
            while stack and stack[-1]['ind'] >= ind:
                stack.pop()
            prevprop = m.group(2)
            if stack:
                stack[-1]['props'][m.group(2)] = m.group(3)
    for c, r in recs:
        anc = [a for a in c['anc'] if a[0] in ('package', 'module_inst', 'interface_inst', 'param_assign', 'gen_scope', 'gen_scope_array', 'design', 'operation', 'tagged_pattern', 'parameter', 'cont_assign')]
        top = []
        for k, rest in anc:
            if k in ('operation', 'tagged_pattern'):
                top.append(k[:3])
            else:
                top.append(k + ':' + re.sub(r', line:.*', '', re.sub(r'file:\S+, ', '', rest)).strip())
        loc = re.search(r'line:\S+, endln:\S+', c['rest'])
        print('%s | constant %s val=%s | ref %s fn=%s parent=%s -> %s' % (
            ' / '.join(top), loc.group(0) if loc else c['rest'], c['props'].get('vpiDecompile', ''),
            r['rest'], r['props'].get('vpiFullName', ''), re.sub(r'file:\S+, ', '', r['refs'].get('vpiParent', '')),
            re.sub(r'file:\S+, ', '', r['refs'].get('vpiActual', ''))))


if __name__ == '__main__':
    run(sys.argv[1])
