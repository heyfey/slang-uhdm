#!/usr/bin/env python3
"""gen_grid.py <out dir> — writes the pass-590 golden grid: a variable whose
type is a bare user type name, declared in a generate block (the definition
view's named_begin).  Grids:
  O  origin of the type name x the type's kind, declaration `T w;`
  F  the declaration's form (dims, initializer, declarators, keywords)
  C  the generate construct that holds the block
  K  the type name names a class (unit, module, block, generic, imported)
  E  a block enum typedef: its base type and the width expression
  M  a block struct typedef whose member is written with a type name
Cases that judge EQUAL / STRICT_NOTEQUAL were moved to
tests/probe/r11u590repro/cases/<grid>/<case>; the residues stay here.
Each case is <out>/<grid>/<case>/dut.sv."""
import os
import sys

OUT = sys.argv[1]

KINDS = {
    'st': 'struct packed {logic [3:0] a;}',
    'en': 'enum logic [3:0] {A, B}',
    'vec': 'logic [3:0]',
    'int': 'int',
    'un': 'union packed {logic [3:0] a; logic [3:0] b;}',
    'us': 'struct {logic [3:0] a;}',
    'al': 'T0',
}


def td(kind):
    pre = 'typedef logic [3:0] T0; ' if kind == 'al' else ''
    return f'{pre}typedef {KINDS[kind]} T;'


def module(unit='', pkg='', imp='', modtd='', gentd='', decl='T w;',
           tparam='', head='module', tail='endmodule', block=None):
    s = ''
    if unit:
        s += unit + '\n'
    if pkg:
        s += f'package p;\n  {pkg}\nendpackage\n'
    ports = '(input logic [3:0] i, output logic [3:0] o)'
    s += f'{head} dut #(parameter bit P = 1\'b1{tparam}) {ports};\n'
    if imp:
        s += f'  {imp}\n'
    if modtd:
        s += f'  {modtd}\n'
    if block is None:
        body = ''
        if gentd:
            body += f'    {gentd}\n'
        body += f'    {decl}\n    assign o = i;\n'
        s += f'  if (P) begin : g\n{body}  end\n'
    else:
        s += block.replace('@GENTD@', gentd).replace('@DECL@', decl)
    s += f'{tail}\n'
    return s


def write(grid, name, text):
    d = os.path.join(OUT, grid, name)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(text)


# Grid O: origin x kind.
for k in KINDS:
    write('O', f'u_{k}', module(unit=td(k)))
    write('O', f'pw_{k}', module(pkg=td(k), imp='import p::*;'))
    write('O', f'pe_{k}', module(pkg=td(k), imp='import p::T;' if k != 'al' else 'import p::T; import p::T0;'))
    write('O', f'm_{k}', module(modtd=td(k)))
    write('O', f'g_{k}', module(gentd=td(k)))
    write('O', f'q_{k}', module(pkg=td(k), decl='p::T w;'))
# a type parameter
write('O', 'tp_vec', module(tparam=', parameter type T = logic [3:0]'))
write('O', 'tp_int', module(tparam=', parameter type T = int'))
write('O', 'tp_ust', module(unit='typedef struct packed {logic [3:0] a;} S;',
                            tparam=', parameter type T = S'))
# typedef in an OUTER generate block
write('O', 'go_st', module(block=
    '  if (P) begin : g\n    typedef struct packed {logic [3:0] a;} T;\n'
    '    if (P) begin : h\n      T w;\n      assign o = i;\n    end\n  end\n'))
# module typedef declared AFTER the generate block
write('O', 'ma_st', module(block=
    '  if (P) begin : g\n    T w;\n    assign o = i;\n  end\n'
    '  typedef struct packed {logic [3:0] a;} T;\n'))

# Grid F: forms, over a resolved ($unit) and an unresolved (module) struct.
for org in ('u', 'm'):
    t = td('st')
    kw = dict(unit=t) if org == 'u' else dict(modtd=t)
    for name, decl in [('plain', 'T w;'), ('udim', 'T w [2];'),
                       ('urange', 'T w [0:1];'), ('init', "T w = '0;"),
                       ('initv', 'T w = i;'),
                       ('two', 'T w, v;'), ('var', 'var T w;'),
                       ('pdim', 'T [1:0] w;'), ('udim_init', "T w [2] = '{default: '0};"),
                       ('static', 'static T w;'), ('const', "const T w = '0;")]:
        write('F', f'{org}_{name}', module(decl=decl, **kw))

# Grid C: constructs, $unit struct (resolved) and module struct (unresolved).
BLOCKS = {
    'if': '  if (P) begin : g\n    @DECL@\n    assign o = i;\n  end\n',
    'else': '  if (!P) begin : f\n    assign o = 0;\n  end else begin : g\n    @DECL@\n    assign o = i;\n  end\n',
    'for': '  for (genvar k = 0; k < 1; k++) begin : g\n    @DECL@\n    assign o = i;\n  end\n',
    'case': '  case (P)\n    1\'b1: begin : g\n      @DECL@\n      assign o = i;\n    end\n    default: begin : f\n      assign o = 0;\n    end\n  endcase\n',
    'nested': '  for (genvar k = 0; k < 1; k++) begin : g\n    if (P) begin : h\n      @DECL@\n      assign o = i;\n    end\n  end\n',
    'unnamed': '  if (P) begin\n    @DECL@\n    assign o = i;\n  end\n',
    'region': '  generate\n    if (P) begin : g\n      @DECL@\n      assign o = i;\n    end\n  endgenerate\n',
    'modscope': '  @DECL@\n  assign o = i;\n',
    'only': '  if (P) begin : g\n    @DECL@\n  end\n  assign o = i;\n',
}
for org in ('u', 'm'):
    t = td('st')
    kw = dict(unit=t) if org == 'u' else dict(modtd=t)
    for name, blk in BLOCKS.items():
        write('C', f'{org}_{name}', module(block=blk, **kw))
    write('C', f'{org}_iface', module(head='interface', tail='endinterface', **kw))

# Grid K: classes and other named types.
write('K', 'cu', module(unit='class T; int a; endclass'))
write('K', 'cm', module(modtd='class T; int a; endclass'))
write('K', 'cg', module(gentd='class T; int a; endclass'))
write('K', 'cpw', module(pkg='class T; int a; endclass', imp='import p::*;'))
write('K', 'cpq', module(pkg='class T; int a; endclass', decl='p::T w;'))
write('K', 'cupar', module(unit='class T #(int N = 1); int a; endclass'))
write('K', 'cupar2', module(unit='class T #(int N = 1); int a; endclass', decl='T #(2) w;'))
write('K', 'cuvirt', module(unit='virtual class T; int a; endclass'))
write('K', 'cuudim', module(unit='class T; int a; endclass', decl='T w [2];'))
write('K', 'cuinit', module(unit='class T; int a; endclass', decl='T w = null;'))
write('K', 'covg', module(modtd='covergroup T; coverpoint i; endgroup'))
# more typedef kinds and dims
write('O', 'u_bit', module(unit='typedef bit [3:0] T;'))
write('O', 'u_bit1', module(unit='typedef bit T;'))
write('O', 'u_log1', module(unit='typedef logic T;'))
write('O', 'u_integer', module(unit='typedef integer T;'))
write('O', 'u_byte', module(unit='typedef byte T;'))
write('O', 'u_pas', module(unit='typedef struct packed {logic [3:0] a;} S; typedef S [1:0] T;'))
write('O', 'u_str', module(unit='typedef string T;'))
write('O', 'u_real', module(unit='typedef real T;'))
write('O', 'u_ua', module(unit='typedef logic [3:0] T [2];'))
write('O', 'g_alu', module(unit='typedef logic [3:0] T0;', gentd='typedef T0 T;'))
write('O', 'g_pq', module(pkg='typedef logic [3:0] T0;', gentd='typedef p::T0 T;'))
write('F', 'u_queue', module(unit=td('st'), decl='T w [$];'))
write('F', 'u_dyn', module(unit=td('st'), decl='T w [];'))
write('F', 'm_queue', module(modtd=td('st'), decl='T w [$];'))
write('F', 'u_init_pos', module(unit=td('st'), decl="T w [2] = '{'0, '0};"))
write('F', 'u_init_op', module(unit=td('st'), decl="T w = i + 1;"))
# a package imported at FILE scope ($unit), and $unit names shadowed
write('O', 'fu_st', module(pkg=td('st')).replace('module dut', 'import p::*;\nmodule dut'))
write('O', 'fu_en', module(pkg=td('en')).replace('module dut', 'import p::*;\nmodule dut'))
write('K', 'cfu', module(pkg='class T; int a; endclass').replace('module dut', 'import p::*;\nmodule dut'))
write('K', 'cfupar', module(pkg='class T #(int N = 1); int a; endclass').replace('module dut', 'import p::*;\nmodule dut'))
write('K', 'cutd', module(unit='class C; int a; endclass\ntypedef C T;'))
write('O', 'sh_st', module(unit='typedef struct packed {logic [3:0] a;} T;',
                            modtd='typedef struct packed {logic [3:0] b;} T;'))
write('O', 'shg_st', module(unit='typedef struct packed {logic [3:0] a;} T;',
                             gentd='typedef struct packed {logic [3:0] b;} T;'))
# Grid E: a block typedef enum whose base width is not a literal
write('E', 'lit', module(gentd='typedef enum logic [3:0] {A, B} T;'))
write('E', 'mpar', module(tparam=', parameter int W = 4', gentd='typedef enum logic [W-1:0] {A, B} T;'))
write('E', 'gpar', module(gentd='localparam int W = 4; typedef enum logic [W-1:0] {A, B} T;'))
write('E', 'mlp', module(modtd='localparam int W = 4;', gentd='typedef enum logic [W-1:0] {A, B} T;'))
write('E', 'noran', module(gentd='typedef enum {A, B} T;'))
write('E', 'int', module(gentd='typedef enum int {A, B} T;'))
# Grid M: a block struct typedef whose MEMBER is written with a type name
MB = 'typedef struct packed {{{m} a;}} T;'
write('M', 'lit', module(gentd=MB.format(m='logic [3:0]')))
write('M', 'blk_st', module(gentd='typedef struct packed {logic [3:0] x;} S; ' + MB.format(m='S')))
write('M', 'blk_al', module(gentd='typedef struct packed {logic [3:0] x;} S0; typedef S0 S; ' + MB.format(m='S')))
write('M', 'blk_vec', module(gentd='typedef logic [3:0] S; ' + MB.format(m='S')))
write('M', 'unit_st', module(unit='typedef struct packed {logic [3:0] x;} S;', gentd=MB.format(m='S')))
write('M', 'mod_st', module(modtd='typedef struct packed {logic [3:0] x;} S;', gentd=MB.format(m='S')))
write('M', 'blk_pa', module(gentd='typedef struct packed {logic [3:0] x;} S; ' + MB.format(m='S [1:0]')))
write('M', 'unit_pa', module(unit='typedef struct packed {logic [3:0] x;} S;', gentd=MB.format(m='S [1:0]')))
write('M', 'mod_pa', module(modtd='typedef struct packed {logic [3:0] x;} S;', gentd=MB.format(m='S [1:0]')))
# anonymous aggregate declarations in the block
write('M', 'anon_en', module(decl='enum logic {A, B} w;'))
write('M', 'anon_st', module(decl='struct packed {logic [3:0] a;} w;'))
