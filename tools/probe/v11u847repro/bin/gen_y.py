#!/usr/bin/env python3
# gen_y.py <outdir>: held-out grid of a declaration typed by a typedef name:
# declaration kind x typedef kind x written form.  Cell Y/<decl>_<td>_<form>/dut.sv
import os, sys
out = sys.argv[1]
TD = {
 'L':  'typedef logic t_t;',
 'LR': 'typedef logic [3:0] t_t;',
 'B':  'typedef bit t_t;',
 'I':  'typedef int t_t;',
 'E':  'typedef enum logic [1:0] {A0, A1} t_t;',
 'SP': 'typedef struct packed {logic a; logic b;} t_t;',
 'AA': 'typedef logic u_t; typedef u_t t_t;',
 'ST': 'typedef string t_t;',
}
FORMS = ['Q', 'W', 'N', 'U', 'X']
DECLS = ['port', 'var', 'net', 'param', 'ret', 'formal', 'flocal', 'blocal',
         'cprop', 'member', 'genfor', 'genif', 'iface', 'pkgvar']
NETOK = {'L', 'LR', 'E', 'SP', 'AA'}
def cell(decl, td, form):
    if decl == 'net' and td not in NETOK: return None
    if decl == 'pkgvar' and form == 'U': return None
    if decl == 'port' and td == 'ST': return None
    pre = ''
    if form == 'U':
        pre = TD[td] + '\n'
    else:
        pre = 'package pk;\n  ' + TD[td] + '\nendpackage\n'
    if form == 'X':
        pre += 'package px;\n  import pk::*;\n  export pk::t_t;\nendpackage\n'
    T = {'Q': 'pk::t_t', 'W': 't_t', 'N': 't_t', 'U': 't_t', 'X': 'px::t_t'}[form]
    imp = {'Q': '', 'W': 'import pk::*;', 'N': 'import pk::t_t;', 'U': '', 'X': ''}[form]
    val = '""' if td == 'ST' else "%s'(0)" % T
    body = ''
    hdr_imp = ''
    port = ''
    if decl == 'port':
        hdr_imp = (' ' + imp) if imp else ''
        port = ' (input %s dv)' % T
        imp_body = ''
    else:
        imp_body = ('  ' + imp + '\n') if imp else ''
    if decl == 'var': body = '  %s dv;\n' % T
    elif decl == 'net': body = '  wire %s dv;\n' % T
    elif decl == 'param': body = '  parameter %s dv = %s;\n' % (T, val)
    elif decl == 'ret': body = '  function automatic %s dv();\n  endfunction\n' % T
    elif decl == 'formal': body = '  function automatic void f(input %s dv);\n  endfunction\n' % T
    elif decl == 'flocal': body = '  function automatic void f();\n    %s dv;\n  endfunction\n' % T
    elif decl == 'blocal': body = '  initial begin : b\n    %s dv;\n  end\n' % T
    elif decl == 'cprop': body = '  class C;\n    %s dv;\n  endclass\n' % T
    elif decl == 'member': body = '  typedef struct {%s dv;} s_t;\n  s_t sv;\n' % T
    elif decl == 'genfor': body = '  for (genvar i = 0; i < 2; i++) begin : g\n    %s dv;\n  end\n' % T
    elif decl == 'genif': body = '  if (1) begin : g\n    %s dv;\n  end\n' % T
    elif decl == 'iface':
        pre += 'interface ifc;\n%s  %s dv;\nendinterface\n' % (imp_body, T)
        imp_body = ''
        body = '  ifc u();\n'
    elif decl == 'pkgvar':
        pre += 'package pk2;\n%s  %s dv;\nendpackage\n' % (imp_body, T)
        imp_body = ''
        body = '  import pk2::*;\n  initial dv = dv;\n'
    src = pre + 'module top%s%s;\n%s%sendmodule\n' % (hdr_imp, port, imp_body, body)
    return src
n = 0
for d in DECLS:
    for t in TD:
        for f in FORMS:
            s = cell(d, t, f)
            if s is None: continue
            p = os.path.join(out, 'Y', '%s_%s_%s' % (d, t, f))
            os.makedirs(p, exist_ok=True)
            open(os.path.join(p, 'dut.sv'), 'w').write(s)
            n += 1
print(n)
