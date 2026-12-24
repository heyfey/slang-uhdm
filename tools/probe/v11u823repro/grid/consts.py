#!/usr/bin/env python3
"""consts.py DUMP: one line per constant of a uhdm-dump text:
<section> <ancestor chain> | dec=<decompile> size=<size> val=<value> ct=<const type>
The ancestor chain is the headers (\\_kind: name) above the constant, the
vpiParent / vpiActual / vpiLhs back-references skipped."""
import re
import sys

lines = open(sys.argv[1], errors='replace').read().split('\n')
sec = ''
stack = []  # (indent, header)
out = []
cur = None
skip_ind = None


def flush():
    global cur
    if cur:
        out.append(cur)
    cur = None


prev = ''
for ln in lines:
    backref = prev.strip() in ('|vpiParent:', '|vpiActual:', '|vpiLhs:', '|vpiInstance:', '|vpiModule:')
    prev = ln
    if backref:
        continue
    if ln.startswith('|uhdm'):
        flush()
        sec = ln[1:].split(':')[0]
        stack = []
        continue
    m = re.match(r'^( *)\\_(\w+):(.*)$', ln)
    if m:
        ind = len(m.group(1))
        if cur and ind <= cur[0]:
            flush()
        while stack and stack[-1][0] >= ind:
            stack.pop()
        kind = m.group(2)
        name = m.group(3).split(',')[0].strip()
        stack.append((ind, kind + ':' + name))
        if kind == 'constant':
            chain = '/'.join(h for i, h in stack[:-1] if not h.startswith(('ref_typespec', 'design')))
            loc = re.search(r'line:(\d+:\d+)', m.group(3))
            cur = [ind, sec, chain, loc.group(1) if loc else '-', {}]
        continue
    m = re.match(r'^( *)\|(\w+|[A-Z]+):(.*)$', ln)
    if m and cur:
        ind = len(m.group(1))
        if ind == cur[0] + 2:
            k, v = m.group(2), m.group(3)
            if k in ('vpiDecompile', 'vpiSize', 'vpiConstType') or re.match(r'^(BIN|HEX|OCT|DEC|INT|UINT|STRING|REAL|SCAL)$', k):
                cur[4][k] = v
flush()
for ind, s, chain, loc, f in out:
    val = [k + ':' + v for k, v in f.items() if k not in ('vpiDecompile', 'vpiSize', 'vpiConstType')]
    print(f"{s} {chain} @{loc} | dec={f.get('vpiDecompile','-')} size={f.get('vpiSize','-')} val={','.join(val) or '-'} ct={f.get('vpiConstType','-')}")
