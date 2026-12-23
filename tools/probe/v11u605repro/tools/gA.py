#!/usr/bin/env python3
"""gA.py <outdir>: held-out grid for § predWalkThroughEarlyParented605.
Names: shadowed name `cs`, other formal `c`, local `x`, local array `a`."""
import os, sys

OUT = sys.argv[1]

W = {  # wrappers: {S} is the inner statement
    'top': '{S}',
    'if': 'if (c == 1) begin {S} end',
    'ifnb': 'if (c == 1) {S}',
    'else': 'if (c == 1) x = 0; else begin {S} end',
    'elif': 'if (c == 1) x = 0; else if (c == 2) begin {S} end',
    'while': 'while (c == 1) begin {S} end',
    'do': 'do begin {S} end while (c == 1);',
    'rep': 'repeat (c) begin {S} end',
    'fev': 'forever begin {S} end',
    'for': 'for (int i = 0; i < 2; i++) begin {S} end',
    'fe': 'foreach (a[i]) begin {S} end',
    'case': 'case (c) 1: begin {S} end default: x = 0; endcase',
    'cdef': 'case (c) 1: x = 0; default: begin {S} end endcase',
    'blk': 'begin {S} end',
    'nmd': 'begin : nb {S} end',
    'uif': 'unique if (c == 1) begin {S} end',
    'pif': 'priority if (c == 1) begin {S} end else x = 0;',
    'aact': 'assert (c == 1) begin {S} end',
    'aelse': 'assert (c == 1) x = 0; else begin {S} end',
}
WT = {  # task only
    'fork': 'fork begin {S} end join',
    'wait': 'wait (c == 1) begin {S} end',
    'dly': '#1 begin {S} end',
    'ev': '@(c) begin {S} end',
    'rcase': 'randcase 1: begin {S} end endcase',
    'cin': 'case (c) inside [0:1]: begin {S} end default: x = 0; endcase',
}

P = {  # positions
    'ifp': 'if (cs == 1) x = 1;',
    'elif3': 'if (c == 1) x = 0; else if (c == 2) x = 1; else if (cs == 1) x = 2;',
    'whilec': 'while (cs == 1) x = x + 1;',
    'doc': 'do x = x + 1; while (cs == 1);',
    'repc': 'repeat (cs) x = x + 1;',
    'casec': 'case (cs) 1: x = 1; default: x = 0; endcase',
    'casei': 'case (c) cs: x = 1; default: x = 0; endcase',
    'cinc': 'case (cs) inside [1:2]: x = 1; default: x = 0; endcase',
    'cini': 'case (c) inside cs: x = 1; default: x = 0; endcase',
    'fori': 'for (int i = cs; i < 2; i++) x = i;',
    'forc': 'for (int i = 0; i < cs; i++) x = i;',
    'fors': 'for (int i = 0; i < 2; i += cs) x = i;',
    'asg': 'x = cs;',
    'tern': 'x = (c == 1) ? cs : 0;',
    'asrt': 'assert (cs == 1) x = 1;',
    'asm': 'assume (cs == 1);',
    'aact': 'assert (c == 1) x = cs; else x = 0;',
    'uifp': 'unique if (cs == 1) x = 1;',
    'pifp': 'priority if (cs == 1) x = 1; else x = 0;',
    'ifbody': 'if (c == 1) x = cs;',
    'whbody': 'while (c == 1) x = cs;',
}
PT = {  # task only positions
    'waitc': 'wait (cs == 1) x = 1;',
    'waitb': 'wait (c == 1) if (cs == 1) x = 1;',
    'dlyc': '#cs x = 1;',
    'evc': '@(cs) x = 1;',
    'rcw': 'randcase cs: x = 1; 1: x = 0; endcase',
}

SHAPE = {  # predicate shapes inside `if (...)` and `while (...)`
    'bare': 'cs',
    'op': 'cs + 1 > 2',
    'neg': '!cs',
    'same': 'cs == cs',
    'tern': '(c == 1 ? cs : 0)',
    'call': 'g(cs) == 1',
    'paren': '((cs))',
    'inside': 'cs inside {1, 2}',
    'cast': 'int\'(cs) == 1',
    'bits': '$bits(cs) == 32',
    'red': '|cs',
    'cmp2': '(cs > 0) && (cs < 9)',
}
SHAPE_T = {  # shapes needing another type of the formal and the package entry
    'mbr': ('s_t', 'cs.m == 1'),
    'sel': ('int2', 'cs[0] == 1'),
    'meth': ('C', 'cs.get() == 1'),
    'sz': ('dyn', 'cs.size() == 1'),
}


def pkg(body, ret='int', entry='int cs;', ctx='pfn', task=False, pre=''):
    hdr = {
        'int': 'int cs', 's_t': 's_t cs', 'int2': 'int cs[2]', 'C': 'C cs', 'dyn': 'int cs[]',
    }
    return body


def mk(ctx, body, ftype='int', entry='int cs;', task=False):
    """Return dut.sv text for context ctx and function BODY (statements)."""
    ft = {'int': 'int cs', 's_t': 's_t cs', 'int2': 'int cs[2]', 'C': 'C cs', 'dyn': 'int cs[]'}[ftype]
    et = {'int': 'int cs;', 's_t': 's_t cs;', 'int2': 'int cs[2];', 'C': 'C cs;', 'dyn': 'int cs[];'}[ftype]
    if entry != 'int cs;':
        et = entry
    common = ('typedef struct packed { int m; } s_t;\n'
              '  class C; function int get(); return 1; endfunction endclass\n'
              '  function automatic int g(int y); return y; endfunction\n')
    loc = 'int x; int a[2];'
    if task:
        sub = f'task t(input {ft}, input int c); {loc}\n    {body}\n  endtask'
    else:
        sub = f'function int f({ft}, int c); {loc}\n    {body}\n    return x;\n  endfunction'
    if ctx == 'pfn' or ctx == 'ptk':
        return f'package p;\n  {common}  {et}\n  {sub}\nendpackage\nmodule top;\n  import p::*;\nendmodule\n'
    if ctx == 'tfloc':
        b = body
        sub = (f'task t(input int c); {ft}; {loc}\n    {b}\n  endtask' if task else
               f'function int f(int c); {ft}; {loc}\n    {b}\n    return x;\n  endfunction')
        return f'package p;\n  {common}  {et}\n  {sub}\nendpackage\nmodule top;\n  import p::*;\nendmodule\n'
    if ctx == 'clsin':
        return f'package p;\n  {common}  {et}\n  class K;\n  {sub}\n  endclass\nendpackage\nmodule top;\n  import p::*;\nendmodule\n'
    if ctx == 'clsst':
        return f'package p;\n  {common}  {et}\n  class K;\n  static {sub}\n  endclass\nendpackage\nmodule top;\n  import p::*;\nendmodule\n'
    if ctx == 'oob':
        if task:
            proto = f'extern task t(input {ft}, input int c);'
            o = f'task K::t(input {ft}, input int c); {loc}\n    {body}\n  endtask'
        else:
            proto = f'extern function int f({ft}, int c);'
            o = f'function int K::f({ft}, int c); {loc}\n    {body}\n    return x;\n  endfunction'
        return f'package p;\n  {common}  {et}\n  class K;\n    {proto}\n  endclass\n  {o}\nendpackage\nmodule top;\n  import p::*;\nendmodule\n'
    if ctx == 'ctor':
        return (f'package p;\n  {common}  {et}\n  class K;\n  function new({ft}, int c); {loc}\n    {body}\n  endfunction\n'
                f'  endclass\nendpackage\nmodule top;\n  import p::*;\nendmodule\n')
    if ctx == 'nest':
        return f'package p;\n  {common}  {et}\n  class O;\n  class K;\n  {sub}\n  endclass\n  endclass\nendpackage\nmodule top;\n  import p::*;\nendmodule\n'
    if ctx == 'mod':
        return f'package p;\n  {common}  {et}\nendpackage\nmodule top;\n  import p::*;\n  {sub}\nendmodule\n'
    if ctx == 'intf':
        return f'package p;\n  {common}  {et}\nendpackage\ninterface ifc;\n  import p::*;\n  {sub}\nendinterface\nmodule top;\n  ifc u();\nendmodule\n'
    if ctx == 'prog':
        return f'package p;\n  {common}  {et}\nendpackage\nprogram pg;\n  import p::*;\n  {sub}\nendprogram\nmodule top;\n  pg u();\nendmodule\n'
    if ctx == 'unit':
        return f'package p;\n  {common}  {et}\nendpackage\nimport p::*;\n{sub}\nmodule top;\nendmodule\n'
    if ctx == 'gen':
        return f'package p;\n  {common}  {et}\nendpackage\nmodule top;\n  import p::*;\n  if (1) begin : gb\n  {sub}\n  end\nendmodule\n'
    raise ValueError(ctx)


def emit(name, text):
    d = os.path.join(OUT, name)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(text)


# 1. two wrappers nested, in both orders, x three positions (package function)
NW = ['if', 'else', 'elif', 'while', 'do', 'rep', 'fev', 'for', 'fe', 'case', 'nmd', 'uif', 'aact', 'aelse', 'cdef']
for w1 in NW:
    for w2 in NW:
        if w1 == w2:
            continue
        for pn in ['ifp', 'whilec']:
            emit(f'n_{w1}_{w2}_{pn}', mk('pfn', W[w1].replace('{S}', W[w2].replace('{S}', P[pn]))))
# three deep
for (a, b, c) in [('while', 'if', 'for'), ('for', 'if', 'while'), ('if', 'while', 'else'), ('else', 'else', 'else'),
                  ('fev', 'if', 'do'), ('rep', 'nmd', 'if'), ('case', 'while', 'if'), ('if', 'case', 'while')]:
    for pn in ['ifp', 'whilec', 'asg']:
        emit(f'n3_{a}_{b}_{c}_{pn}', mk('pfn', W[a].replace('{S}', W[b].replace('{S}', W[c].replace('{S}', P[pn])))))

# 2. every position under single wrappers (package function / task)
for wn, wt in W.items():
    for pn, pt in P.items():
        emit(f's_{wn}_{pn}', mk('pfn', wt.replace('{S}', pt)))
for wn, wt in list(WT.items()) + [('top', '{S}'), ('else', W['else']), ('while', W['while'])]:
    for pn, pt in list(PT.items()) + [('ifp', P['ifp']), ('whilec', P['whilec']), ('asg', P['asg']), ('repc', P['repc'])]:
        emit(f't_{wn}_{pn}', mk('ptk', wt.replace('{S}', pt), task=True))

# 3. predicate shapes in if / while / do / repeat, at top and in an else arm
for sn, st in SHAPE.items():
    for wn in ['top', 'else', 'for']:
        for kind, tmpl in [('if', 'if ({E}) x = 1;'), ('wh', 'while ({E}) x = 1;'), ('do', 'do x = 1; while ({E});')]:
            emit(f'sh_{sn}_{wn}_{kind}', mk('pfn', W[wn].replace('{S}', tmpl.replace('{E}', st))))
    emit(f'sh_{sn}_top_asg', mk('pfn', f'x = {st};'))
for sn, (ft, st) in SHAPE_T.items():
    for wn in ['top', 'else', 'for']:
        for kind, tmpl in [('if', 'if ({E}) x = 1;'), ('wh', 'while ({E}) x = 1;')]:
            emit(f'sh_{sn}_{wn}_{kind}', mk('pfn', W[wn].replace('{S}', tmpl.replace('{E}', st)), ftype=ft))
    emit(f'sh_{sn}_top_asg', mk('pfn', f'x = {st};', ftype=ft))
emit('sh_fe_arr_top', mk('pfn', 'foreach (cs[i]) x = i;', ftype='int2'))
emit('sh_fe_arr_else', mk('pfn', W['else'].replace('{S}', 'foreach (cs[i]) x = i;'), ftype='int2'))
emit('sh_asgc_if', mk('pfn', 'if ((x = cs) == 1) x = 1;'))
emit('sh_asgc_wh', mk('pfn', 'while ((x = cs) == 1) x = 1;'))
emit('sh_ret_top', mk('pfn', 'return cs;'))
emit('sh_ret_else', mk('pfn', W['else'].replace('{S}', 'return cs;')))
emit('sh_ret_while', mk('pfn', W['while'].replace('{S}', 'return cs;')))

# 4. contexts
CP = ['ifp', 'whilec', 'repc', 'asg', 'doc']
for ctx in ['pfn', 'tfloc', 'clsin', 'clsst', 'oob', 'ctor', 'nest', 'mod', 'intf', 'prog', 'unit', 'gen']:
    for wn in ['top', 'else', 'while', 'for']:
        for pn in CP:
            emit(f'c_{ctx}_{wn}_{pn}', mk(ctx, W[wn].replace('{S}', P[pn])))
for ctx in ['ptk', 'tfloc', 'oob']:
    for wn in ['top', 'else', 'while', 'for']:
        for pn in CP:
            emit(f'ct_{ctx}_{wn}_{pn}', mk(ctx, W[wn].replace('{S}', P[pn]), task=True))

# 5. the package entry's kind and the formal's direction
ENT = {
    'param': 'parameter int cs = 1;',
    'lparam': 'localparam int cs = 1;',
    'chandle': 'C cs;',
    'tdef': 'typedef int cs;',
    'fname': 'function int cs(); return 1; endfunction',
    'econst': 'typedef enum {cs, dd} e_t;',
    'str': 'string cs;',
    'var': 'int cs;',
}
for en, et in ENT.items():
    for wn in ['top', 'else', 'while']:
        for pn in ['ifp', 'whilec', 'asg']:
            emit(f'e_{en}_{wn}_{pn}', mk('pfn', W[wn].replace('{S}', P[pn]), entry=et))
# entry imported from another package
for wn in ['top', 'else', 'while']:
    for pn in ['ifp', 'whilec', 'asg']:
        body = W[wn].replace('{S}', P[pn])
        emit(f'e_imp_{wn}_{pn}',
             'package q;\n  int cs;\nendpackage\npackage p;\n  import q::*;\n'
             f'  function int f(int cs, int c); int x; int a[2];\n    {body}\n    return x;\n  endfunction\n'
             'endpackage\nmodule top;\n  import p::*;\nendmodule\n')
DIR = {'out': 'output int cs', 'inout': 'inout int cs', 'ref': 'ref int cs', 'dflt': 'input int cs = 1',
       'const': 'const ref int cs'}
for dn, dt in DIR.items():
    for wn in ['top', 'else', 'while']:
        for pn in ['ifp', 'whilec', 'asg']:
            body = W[wn].replace('{S}', P[pn])
            emit(f'd_{dn}_{wn}_{pn}',
                 'package p;\n  int cs;\n'
                 f'  function automatic int f({dt}, input int c); int x; int a[2];\n    {body}\n    return x;\n  endfunction\n'
                 'endpackage\nmodule top;\n  import p::*;\nendmodule\n')
# block local, loop variable
for wn in ['top', 'else', 'while']:
    for pn in ['ifp', 'whilec', 'asg']:
        body = W[wn].replace('{S}', P[pn])
        emit(f'b_blkloc_{wn}_{pn}',
             'package p;\n  int cs;\n'
             f'  function int f(int c); int x; int a[2];\n    begin int cs; {body} end\n    return x;\n  endfunction\n'
             'endpackage\nmodule top;\n  import p::*;\nendmodule\n')
emit('b_loopvar_ifp', mk('pfn', 'for (int cs = 0; cs < 2; cs++) if (cs == 1) x = 1;').replace('int cs, int c', 'int c'))
emit('b_loopvar_wh', mk('pfn', 'for (int cs = 0; cs < 2; cs++) while (cs == 1) x = 1;').replace('int cs, int c', 'int c'))
# two importers / no importer
for pn in ['ifp', 'whilec', 'asg']:
    t = mk('pfn', W['else'].replace('{S}', P[pn]))
    emit(f'i_none_{pn}', t.replace('module top;\n  import p::*;\nendmodule\n', 'module top;\nendmodule\n'))
    emit(f'i_two_{pn}', t.replace('module top;', 'package r;\n  import p::*;\nendpackage\npackage r2;\n  import p::*;\nendpackage\nmodule top;'))
