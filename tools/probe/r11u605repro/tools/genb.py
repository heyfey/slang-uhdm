#!/usr/bin/env python3
"""genb.py <outdir>: step-B grid (a built-in method read without parentheses
in the clone an importing package makes of a package subroutine)."""
import os, sys
RECV = {  # name: (declaration, initialisation)
 'fix':   ('int q[3];', "q = '{1, 2, 3};"),
 'que':   ('int q[$];', 'q.push_back(1);'),
 'dyn':   ('int q[];', 'q = new[2];'),
 'asc':   ('int q[string];', 'q["a"] = 1;'),
 'str':   ('string q;', 'q = "ab";'),
 'enm':   ('e_t q;', 'q = A;'),
 'pk':    ('bit [3:0][7:0] q;', 'q = 0;'),
}
METH = {
 'fix': ['max', 'min', 'size', 'sum', 'product', 'unique', 'num'],
 'que': ['max', 'min', 'size', 'sum', 'pop_front', 'pop_back', 'unique_index'],
 'dyn': ['max', 'size', 'sum'],
 'asc': ['max', 'size', 'num'],
 'str': ['len', 'toupper', 'atoi'],
 'enm': ['first', 'last', 'num', 'name', 'next'],
 'pk':  ['size', 'max'],
}
POS = {
 'rhs':  'x = q.{M};',
 'cond': 'if (q.{M} == 0) x = 1;',
 'arg':  '$display(q.{M});',
}
HOME = {
 # free package function, cloned into t by `import p::*`
 'fn': ("package p;\n  {T}function void f();\n    {D}\n    int x[$];\n    int y;\n    string z;\n    {I}\n    {S}\n  endfunction\nendpackage\n"
        "package t;\n  import p::*;\nendpackage\nmodule top;\n  import t::*;\nendmodule\n"),
 # out-of-body method of a package class
 'oob': ("package p;\n  {T}class c;\n    extern function void f();\n  endclass\n  function void c::f();\n    {D}\n    int x[$];\n    int y;\n    string z;\n    {I}\n    {S}\n  endfunction\nendpackage\n"
         "package t;\n  import p::*;\nendpackage\nmodule top;\n  import t::*;\nendmodule\n"),
}
out = sys.argv[1]
for h, ht in HOME.items():
    for r, (dcl, ini) in RECV.items():
        for m in METH[r]:
            for p, pt in POS.items():
                if h == 'oob' and p != 'rhs':
                    continue
                qret = m in ('min', 'max', 'unique', 'unique_index')
                sret = m in ('name', 'toupper')
                if qret and p == 'cond':
                    continue
                lhs = 'x' if qret else ('z' if sret else 'y')
                s = pt.replace('{M}', m).replace('x = ', lhs + ' = ').replace(') x = 1', ') y = 1')
                src = ht.replace('{T}', 'typedef enum {A, B} e_t;\n  ' if r == 'enm' else '').replace('{D}', dcl).replace('{I}', ini).replace('{S}', s)
                d = os.path.join(out, f'{h}_{r}_{m}_{p}')
                os.makedirs(d, exist_ok=True)
                open(os.path.join(d, 'dut.sv'), 'w').write(src)
