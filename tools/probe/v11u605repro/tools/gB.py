#!/usr/bin/env python3
"""gB.py <outdir>: held-out grid for § cloneBareBuiltinIsMethodCall605.
Receiver `rv`, result `n`, scratch `k`; importer packages imp1..imp3."""
import os, sys

OUT = sys.argv[1]

RECV = {  # decl, builtins usable in an expression (no parentheses), statement builtins
    'que': ('int rv[$];', ['size', 'sum', 'min', 'max', 'product', 'pop_front', 'pop_back', 'and', 'or', 'xor'],
            ['delete', 'sort', 'rsort', 'reverse', 'shuffle']),
    'dyn': ('int rv[];', ['size', 'sum', 'min', 'max', 'product'], ['delete', 'sort', 'reverse']),
    'asc': ('int rv[int];', ['num', 'size', 'sum'], ['delete']),
    'fix': ('int rv[4];', ['size', 'sum', 'min', 'max', 'product'], ['sort', 'reverse']),
    'str': ('string rv;', ['len', 'toupper', 'tolower', 'atoi', 'atohex', 'atobin', 'atoreal'], []),
    'enm': ('e_t rv;', ['name', 'next', 'prev', 'first', 'last', 'num'], []),
    'cls': ('C rv;', ['get'], ['go']),
    'evt': ('event rv;', ['triggered'], []),
    'mbx': ('mailbox rv;', ['num'], []),
    'sem': ('semaphore rv;', [], []),
    'stc': ('st_t rv;', ['size'], []),
    'qst': ('st_t rv[$];', ['size'], []),
    'pkd': ('logic [3:0] rv;', ['size'], []),
}
COMMON = ('typedef enum {E0, E1, E2} e_t;\n'
          '  typedef struct { int size; } st_t;\n'
          '  class C; function int get(); return 1; endfunction function void go(); endfunction endclass\n')


def wrap(sub, home='fn', importers='p1', extra_pkg=''):
    imp = {
        'p0': 'module top;\n  import p::*;\nendmodule\n',
        'p1': 'package imp1;\n  import p::*;\nendpackage\nmodule top;\n  import imp1::*;\nendmodule\n',
        'p2': 'package imp1;\n  import p::*;\nendpackage\npackage imp2;\n  import p::*;\nendpackage\nmodule top;\n  import imp1::*;\nendmodule\n',
        'p3': ('package imp1;\n  import p::*;\nendpackage\npackage imp2;\n  import p::*;\nendpackage\n'
               'package imp3;\n  import p::*;\nendpackage\nmodule top;\nendmodule\n'),
        'pn': 'package imp1;\n  import p::f;\nendpackage\nmodule top;\nendmodule\n',
        'px': 'package imp1;\n  import p::*;\n  export p::*;\nendpackage\npackage imp2;\n  import imp1::*;\nendpackage\nmodule top;\nendmodule\n',
        'un': 'import p::*;\nmodule top;\nendmodule\n',
        'none': 'module top;\nendmodule\n',
        'chain': 'package imp1;\n  import p::*;\nendpackage\npackage imp2;\n  import imp1::*;\nendpackage\nmodule top;\nendmodule\n',
    }[importers]
    return f'package p;\n  {COMMON}{extra_pkg}  {sub}\nendpackage\n{imp}'


def fn(decl, body, ret='int', task=False, formal=''):
    if task:
        return f'task automatic f({formal}); int n; int k; {decl}\n    {body}\n  endtask'
    return f'function automatic {ret} f({formal}); int n; int k; {decl}\n    {body}\n    return n;\n  endfunction'


def emit(name, text):
    d = os.path.join(OUT, name)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(text)


POS = {
    'rhs': 'n = rv.{m};',
    'cond': 'if (rv.{m} == 1) n = 1;',
    'arg': '$display(rv.{m});',
    'loopb': 'for (int i = 0; i < rv.{m}; i++) n = i;',
    'idx': 'n = k + rv.{m};',
    'cast': "n = int'(rv.{m});",
    'whc': 'while (rv.{m} == 1) n = 1;',
}
# 1. receiver x builtin x position, free function, one importer package
for rn, (decl, ms, sts) in RECV.items():
    for m in ms:
        for pn, pt in POS.items():
            emit(f'r_{rn}_{m}_{pn}', wrap(fn(decl, pt.replace('{m}', m))))
    for m in sts:
        emit(f'r_{rn}_{m}_stmt', wrap(fn(decl, f'rv.{m};')))
# 2. homes and importers, on two receivers
HOMES = ['fn', 'tk', 'clsin', 'clsst', 'oob', 'ctor', 'oobtk']
for rn, m in [('que', 'size'), ('str', 'len'), ('enm', 'name'), ('asc', 'num')]:
    decl = RECV[rn][0]
    body = f'n = rv.{m};'
    for imp in ['p0', 'p1', 'p2', 'p3', 'pn', 'px', 'un', 'none', 'chain']:
        emit(f'i_{rn}_{imp}', wrap(fn(decl, body), importers=imp))
    for h in HOMES:
        if h == 'fn':
            sub = fn(decl, body)
        elif h == 'tk':
            sub = fn(decl, body, task=True)
        elif h == 'clsin':
            sub = 'class K;\n  ' + fn(decl, body) + '\n  endclass'
        elif h == 'clsst':
            sub = 'class K;\n  static ' + fn(decl, body) + '\n  endclass'
        elif h == 'oob':
            sub = ('class K;\n    extern function int f();\n  endclass\n'
                   f'  function int K::f(); int n; int k; {decl}\n    {body}\n    return n;\n  endfunction')
        elif h == 'oobtk':
            sub = ('class K;\n    extern task f();\n  endclass\n'
                   f'  task K::f(); int n; int k; {decl}\n    {body}\n  endtask')
        elif h == 'ctor':
            sub = f'class K;\n  int n;\n  function new(); int k; {decl}\n    {body}\n  endfunction\n  endclass'
        emit(f'h_{rn}_{h}', wrap(sub))
# 3. receiver binding
for rn, m in [('que', 'size'), ('str', 'len'), ('enm', 'num'), ('dyn', 'max')]:
    decl = RECV[rn][0]
    typ = decl.split(' rv')[0]
    dims = decl.split('rv')[1].rstrip(';')
    body = f'n = rv.{m};'
    # TF-item local (the law's population)
    emit(f'b_{rn}_loc', wrap(fn(decl, body)))
    # formal
    emit(f'b_{rn}_formal', wrap(fn('', body, formal=f'input {typ} rv{dims}')))
    # block local
    emit(f'b_{rn}_blk', wrap(fn('', f'begin {decl} {body} end')))
    # named block local
    emit(f'b_{rn}_nblk', wrap(fn('', f'begin : nb {decl} {body} end')))
    # static local
    emit(f'b_{rn}_static', wrap(fn(f'static {decl}', body)))
    # package variable
    emit(f'b_{rn}_pkgv', wrap(fn('', body), extra_pkg=f'{decl}\n  '))
    # package variable shadowed by a local of the same name
    emit(f'b_{rn}_shadow', wrap(fn(decl, body), extra_pkg=f'{decl}\n  '))
    # class property, in-body and out-of-body
    emit(f'b_{rn}_propin', wrap(f'class K;\n  {decl}\n  ' + fn('', body) + '\n  endclass'))
    emit(f'b_{rn}_propoob', wrap(f'class K;\n  {decl}\n    extern function int f();\n  endclass\n'
                                 f'  function int K::f(); int n; int k;\n    {body}\n    return n;\n  endfunction'))
    # this.rv.m / obj.rv.m
    emit(f'b_{rn}_this', wrap(f'class K;\n  {decl}\n  ' + fn('', f'n = this.rv.{m};') + '\n  endclass'))
    emit(f'b_{rn}_obj', wrap(f'class K;\n  {decl}\n  endclass\n  ' + fn('K o;', f'n = o.rv.{m};')))
    # selected receiver: array of the type
    emit(f'b_{rn}_sel', wrap(fn(f'{typ} rv[2]{dims};', f'n = rv[0].{m};')))
# foreach loop variable
emit('b_fe_key_len', wrap(fn('string ss[string];', 'foreach (ss[rv]) n = rv.len;')))
emit('b_fe_key_size', wrap(fn('int qq[$][$];', 'foreach (qq[rv]) n = qq[rv].size;')))
# a with clause, a class handle with the method name, a struct with member size
emit('w_with', wrap(fn('int rv[$]; int q2[$];', 'q2 = rv.find with (item == rv.size);')))
emit('w_parens', wrap(fn('int rv[$];', 'n = rv.size();')))
emit('w_two', wrap(fn('int rv[$]; int r2[$];', 'n = rv.size + r2.size;')))
emit('w_same_twice', wrap(fn('int rv[$];', 'n = rv.size; k = rv.size;')))
emit('w_dflt', wrap('int rv[$];\n  ' + fn('', 'n = c;', formal='input int c = rv.size')))
emit('w_never_called', wrap(fn('int rv[$];', 'n = rv.size;'), importers='p1'))
emit('w_called', wrap(fn('int rv[$];', 'n = rv.size;') + '\n  function int g(); return f(); endfunction', importers='p1'))
