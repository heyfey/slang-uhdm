#!/usr/bin/env python3
"""grid.py <out dir>: write the site grid of verifier pass 855 (item (d)).

One cell per (literal form, site); each cell holds every target type the site
admits, one declaration or assignment per line, so the constant at a target
is found by its line and the literal's column.  Sites:

  Mnda  a module body's net declaration assignment     (LitSite::ModuleNda)
  Mvar  a module body's variable initializer           (LitSite::VarInit)
  Mca   a module body's `assign` to a net or variable  (LitSite::ModuleCa)
  Gnda  the same as Mnda inside `if (1) begin : g`     (LitSite::GenNda)
  Gvar  the same as Mvar inside the generate block     (emitGenScopes' variable)
  Gcai  `assign` inside the generate block, target declared there
  Gcao  `assign` inside the generate block, target of the module body
  Fnda  Mnda inside `for (genvar i = 0; i < 3; i++) begin : f` (three iterations)

Targets: t1 logic [7:0], t2 logic signed [7:0], t3 bit [7:0], t4 int,
t5 integer, t6 a packed struct of 8 bits, t7 real, t8 string, t9 logic [39:0].
A net takes t1 t2 t6 t9; a variable every type; a string target only a string
literal, a real or string target no string literal / no non-string literal.
The table of literals is LITS (id, text)."""
import os
import sys

LITS = [
    ('L01', "5"), ('L02', "300"), ('L03', "-3"), ('L04', "8'hA5"),
    ('L05', "12'hABC"), ('L06', "4'hA"), ('L07', "8'b10100101"),
    ('L08', "12'b101010101010"), ('L09', "2'b10"), ('L10', "8'o17"),
    ('L11', "8'd200"), ('L12', "'hA5"), ('L13', "'b101"), ('L14', "'o17"),
    ('L15', "'d5"), ('L16', "4'shA"), ('L17', "2'sb10"), ('L18', "8'sd5"),
    ('L19', "'sb1010"), ('L20', "8'hxF"), ('L21', "4'b1x0z"), ('L22', "'bx1"),
    ('L23', "'0"), ('L24', "'1"), ('L25', "'x"), ('L26', "'z"),
    ('L27', "1.5"), ('L28', "10ns"), ('L29', '"hi"'), ('L30', "40'h123456789"),
    ('L31', "'h123456789"), ('L32', "4'sh5"), ('L33', "8'sb11110000"),
    ('L34', "16'hFFFF"), ('L35', "'b1z"),
]
TGT = {
    't1': 'logic [7:0]', 't2': 'logic signed [7:0]', 't3': 'bit [7:0]',
    't4': 'int', 't5': 'integer', 't6': 'st_t', 't7': 'real', 't8': 'string',
    't9': 'logic [39:0]',
}
NET = ['t1', 't2', 't6', 't9']
# a net is written with the implicit data type (`wire [7:0]`), as the
# implementer's D cells
NTGT = lambda t: TGT[t].replace('logic ', '')
VAR = ['t1', 't2', 't3', 't4', 't5', 't6', 't7', 't8', 't9']


def admits(t, lit):
    s = lit.startswith('"')
    if t == 't8':
        return s
    if t == 't7':
        return not s
    return True


HDR = 'module top;\n  typedef struct packed { logic [3:0] a; logic [3:0] b; } st_t;\n'


def cell(site, lit):
    ind = '  '
    pre, post = '', ''
    if site[0] == 'G':
        pre, post, ind = '  if (1) begin : g\n', '  end\n', '    '
    if site[0] == 'F':
        pre, post, ind = '  for (genvar i = 0; i < 3; i++) begin : f\n', '  end\n', '    '
    kind = site[1:]
    body, outer = [], []
    if kind == 'nda':
        for t in NET:
            if admits(t, lit):
                body.append('%swire %s n%s = %s;' % (ind, NTGT(t), t[1:], lit))
    elif kind == 'var':
        for t in VAR:
            if admits(t, lit):
                body.append('%s%s v%s = %s;' % (ind, TGT[t], t[1:], lit))
    else:
        # (no string target: a continuous assignment to a string variable
        # is not legal)
        lit_ok = lambda t: admits(t, lit) and t != 't8'
        decl = body if kind == 'cai' else outer
        dind = ind if kind == 'cai' else '  '
        for t in NET:
            if lit_ok(t):
                decl.append('%swire %s n%s;' % (dind, NTGT(t), t[1:]))
        for t in VAR:
            if lit_ok(t):
                decl.append('%s%s v%s;' % (dind, TGT[t], t[1:]))
        for t in NET:
            if lit_ok(t):
                body.append('%sassign n%s = %s;' % (ind, t[1:], lit))
        for t in VAR:
            if lit_ok(t):
                body.append('%sassign v%s = %s;' % (ind, t[1:], lit))
    if site == 'Mca':
        return HDR + '\n'.join(outer + body) + '\nendmodule\n'
    txt = HDR
    if outer:
        txt += '\n'.join(outer) + '\n'
    return txt + pre + '\n'.join(body) + '\n' + post + 'endmodule\n'


SITES = ['Mnda', 'Mvar', 'Mca', 'Gnda', 'Gvar', 'Gcai', 'Gcao', 'Fnda']

if __name__ == '__main__':
    out = sys.argv[1]
    for lid, lit in LITS:
        for site in SITES:
            d = os.path.join(out, '%s_%s' % (lid, site))
            os.makedirs(d, exist_ok=True)
            with open(os.path.join(d, 'dut.sv'), 'w') as fh:
                fh.write(cell(site, lit))
