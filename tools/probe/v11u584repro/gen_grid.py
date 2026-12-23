#!/usr/bin/env python3
# held-out grid generator for v11u584 (written before reading the implementer's cases)
import os, sys
R = sys.argv[1]  # output directory
os.makedirs(R, exist_ok=True)

def case(name, text, params):
    d = f'{R}/{name}'; os.makedirs(d, exist_ok=True)
    open(f'{d}/dut.sv', 'w').write(text)
    open(f'{d}/params', 'w').write(' '.join(params) + '\n')

TYPES = {
    'real': 'real', 'sreal': 'shortreal', 'rtime': 'realtime', 'untyped': '',
    'int': 'int', 'byte': 'byte', 'ubyte': 'byte unsigned', 'bit': 'bit',
    'l8': 'logic [7:0]', 'ls8': 'logic signed [7:0]', 'l33': 'logic [32:0]',
    'l64': 'logic [63:0]', 'l65': 'logic [64:0]', 'uint': 'int unsigned',
    'longint': 'longint', 'integer': 'integer',
}
POS = ['2.0', '0.0', '2147483648.0', '4294967296.0', '9007199254740992.0',
       '9223372036854775808.0', '18446744073709551616.0', '1.0e30',
       '1.75', '0.5', '1.0e-30', '1.0e-7', '3.0e9']
NEG = ['2.0', '0.5', '0.0', '2147483648.0', '1.75', '3.0e9']

def decl(kw, t, n, v):
    return f'  {kw} {t + " " if t else ""}{n} = {v};\n'

for tk, t in TYPES.items():
    # literal road, expression roads, in top as localparam
    roads = {
        'lit': [(v, v) for v in POS],
        'mul': [(v, f'{v} * 1.0') for v in POS],
        'add': [(v, f'0.0 + {v}') for v in POS],
        'neg': [('-' + v, f'-{v}') for v in NEG] + [('-' + v, f'0.0 - {v}') for v in NEG],
        'dneg': [(v, f'-(-{v})') for v in POS[:9]] + [(v, f'(2.0 * {v}) / 2.0') for v in POS[:9]],
    }
    for rk, vals in roads.items():
        txt = 'module top(output logic o);\n'
        ps = []
        for i, (_, e) in enumerate(vals):
            txt += decl('localparam', t, f'P{i}', e); ps.append(f'P{i}')
        txt += '  assign o = 1\'b0;\nendmodule\n'
        case(f'G1_{tk}_{rk}', txt, ps)
    # override road: child parameter, actual literal / expression
    for rk, vals in (('ovlit', [(v, v) for v in POS]), ('ovmul', [(v, f'{v} * 1.0') for v in POS]),
                     ('ovneg', [('-' + v, f'-{v}') for v in NEG])):
        txt = 'module m #(\n' + ',\n'.join(f'  parameter {t + " " if t else ""}P{i} = 0' for i in range(len(vals))) + '\n) ();\nendmodule\n'
        txt += 'module top(output logic o);\n  m #(' + ', '.join(f'.P{i}({e})' for i, (_, e) in enumerate(vals)) + ') u();\n'
        txt += '  assign o = 1\'b0;\nendmodule\n'
        case(f'G1_{tk}_{rk}', txt, [f'P{i}' for i in range(len(vals))])
    # top-level `parameter` (not localparam), expression
    txt = 'module top #(\n' + ',\n'.join(f'  parameter {t + " " if t else ""}P{i} = {v} * 1.0' for i, v in enumerate(['2.0', '1.75', '0.0'])) + ',\n'
    txt += ',\n'.join(f'  parameter {t + " " if t else ""}P{i + 3} = -{v}' for i, v in enumerate(['2.0', '0.5'])) + '\n) (output logic o);\n  assign o = 1\'b0;\nendmodule\n'
    case(f'G1_{tk}_topparam', txt, [f'P{i}' for i in range(5)])

# G2: operand kinds (real, int, untyped)
EXPRS = [
    '1 + 0.5', '2 + 0.0', '3 / 2.0', '1.5 * 2', '2 ** 0.5', '2.0 ** 2', '2.0 ** -1', '-2.0 ** 2',
    '(1.0 + 1.0)', '((1.0 + 0.5) * 2.0) - 0.5', '-(2.0)', '2.0 - -1.5', '+2.0', '+1.5 + 0.0',
    '0.1 + 0.2', '1.0 / 3.0', '1.0e20 + 0.5', '1.0e300 * 1.0e10', '0.0 / 0.0', '-(1.0 / 0.0)', '1.0 / 0.0',
    '-0.5', '-1.0e-7', '-0.0', '0.0 * -1.0',
    '$sqrt(4.0)', '$itor(2)', '$ceil(1.2)', '$pow(2.0, 3.0)', '$ln(1.0)', '$sqrt(4.0) + 0.5',
    "real'(3)", "real'(3) + 0.5", "real'(1.5) * 2.0", '1 ? 2.0 : 3.0', '(1.0 < 2.0) + 0.5',
    "8'hFF * 1.0", "-8'sd1 + 0.5", "1'bx + 0.5", '5 / 2 + 0.5', '7 % 3 + 0.5', '(2.0 + 1.0) * (1.0 - 0.5)',
    '2.5e0 + 0.5e0', '1.0 - 1.0', '1.5 - 2.0', '-1.5 + 0.25', '2 * 3 + 0.0', '1_000.0 + 0.5', '6.0 / 4.0',
]
for tk in ('real', 'int', 'untyped', 'l8'):
    t = TYPES[tk]
    txt = 'module top(output logic o);\n'
    for i, e in enumerate(EXPRS):
        txt += decl('localparam', t, f'P{i}', e)
    txt += '  assign o = 1\'b0;\nendmodule\n'
    case(f'G2_{tk}', txt, [f'P{i}' for i in range(len(EXPRS))])

# G2b: parameter operands
OPS = {
    'qreal': 'localparam real Q = 1.0;', 'qrealfrac': 'localparam real Q = 1.5;',
    'qint': 'localparam int Q = 1;', 'quntr': 'localparam Q = 1.0;', 'quntint': 'localparam Q = 1;',
    'qexpr': 'localparam real Q = 1.0 + 0.5;', 'qsized': "localparam Q = 8'd3;", 'qx': "localparam Q = 4'b1x01;",
    'qsys': 'localparam real Q = $sqrt(4.0);', 'qcast': "localparam real Q = real'(2);",
    'ql8': 'localparam logic [7:0] Q = 200;', 'qneg': 'localparam real Q = -2.0;',
}
for ok, qd in OPS.items():
    for tk in ('real', 'int', 'untyped'):
        t = TYPES[tk]
        txt = 'module top(output logic o);\n  ' + qd + '\n'
        for i, e in enumerate(['Q * 2.0', 'Q + 0.5', '-Q', 'Q / 4.0', 'Q + Q']):
            txt += decl('localparam', t, f'P{i}', e)
        txt += '  assign o = 1\'b0;\nendmodule\n'
        case(f'G2b_{ok}_{tk}', txt, [f'P{i}' for i in range(5)])
# package operand, overridden operand
txt = 'package pk;\n  localparam real Q = 1.5;\n  localparam int QI = 3;\nendpackage\nmodule top(output logic o);\n'
for i, e in enumerate(['pk::Q * 2.0', 'pk::Q + 0.25', '-pk::Q', 'pk::QI + 0.5', 'pk::QI * 1.0']):
    txt += decl('localparam', 'real', f'P{i}', e)
txt += '  assign o = 1\'b0;\nendmodule\n'
case('G2c_pkgop', txt, [f'P{i}' for i in range(5)])
txt = 'package pk;\n  localparam real Q = 1.5;\nendpackage\nmodule top(output logic o);\n  import pk::*;\n'
for i, e in enumerate(['Q * 2.0', 'Q + 0.25', '-Q']):
    txt += decl('localparam', 'real', f'P{i}', e)
txt += '  assign o = 1\'b0;\nendmodule\n'
case('G2c_impop', txt, [f'P{i}' for i in range(3)])
for qv in ('1.0', '1.5', '2'):
    txt = f'module m #(parameter real Q = 0.0) (output logic o);\n'
    for i, e in enumerate(['Q * 2.0', 'Q + 0.25', '-Q', 'Q + 1.0']):
        txt += decl('localparam', 'real', f'P{i}', e)
    txt += '  assign o = 1\'b0;\nendmodule\n'
    txt += f'module top(output logic o);\n  m #(.Q({qv})) u(.o(o));\nendmodule\n'
    case(f'G2c_ovop_{qv.replace(".", "p")}', txt, [f'P{i}' for i in range(4)])
# time literal
txt = '`timescale 1ns/1ps\nmodule top(output logic o);\n'
for i, e in enumerate(['1.5ns', '1.5ns + 0.0', '2ns * 1.0', '1ns + 1ps']):
    txt += decl('localparam', 'realtime', f'P{i}', e)
txt += '  assign o = 1\'b0;\nendmodule\n'
case('G2d_time', txt, [f'P{i}' for i in range(4)])

# G3: where the parameter lives
E = ['1.5 + 0.25', '1.0 + 1.0', '-2.0']
def body(t='real'):
    return ''.join(decl('localparam', t, f'P{i}', e) for i, e in enumerate(E))
ps3 = [f'P{i}' for i in range(3)]
case('G3_gen_if', 'module top(output logic o);\n  if (1) begin : g\n' + body() + '  end\n  assign o = 1\'b0;\nendmodule\n', ps3)
case('G3_gen_for', 'module top(output logic o);\n  for (genvar k = 0; k < 2; k++) begin : g\n' + body() + '  end\n  assign o = 1\'b0;\nendmodule\n', ps3)
case('G3_intf', 'interface ifc;\n' + body() + 'endinterface\nmodule top(output logic o);\n  ifc i();\n  assign o = 1\'b0;\nendmodule\n', ps3)
case('G3_program', 'program prg;\n' + body() + 'endprogram\n', ps3)
case('G3_unit', ''.join(decl('localparam', 'real', f'P{i}', e).strip() + '\n' for i, e in enumerate(E)) + 'module top(output logic o);\n  assign o = 1\'b0;\nendmodule\n', ps3)
case('G3_child2', 'module m(output logic o);\n' + body() + '  assign o = 1\'b0;\nendmodule\nmodule top(output logic o1, o2);\n  m u1(.o(o1));\n  m u2(.o(o2));\nendmodule\n', ps3)
case('G3_childdef', 'module m #(' + ', '.join(f'parameter real P{i} = {e}' for i, e in enumerate(E)) + ') (output logic o);\n  assign o = 1\'b0;\nendmodule\nmodule top(output logic o);\n  m u(.o(o));\nendmodule\n', ps3)
case('G3_childpar', 'module m #(parameter real X = 0.0) (output logic o);\n  assign o = 1\'b0;\nendmodule\nmodule top(output logic o);\n' + body() + '  m #(.X(P0)) u(.o(o));\nendmodule\n', ps3 + ['X'])
case('G3_pkg', 'package pk;\n' + body() + 'endpackage\nmodule top(output logic o);\n  assign o = 1\'b0;\nendmodule\n', ps3)
case('G3_func', 'module top(output logic o);\n  function automatic real f();\n' + body().replace('  localparam', '    localparam') + '    return P0;\n  endfunction\n  assign o = 1\'b0;\nendmodule\n', ps3)
case('G3_class', 'class C #(parameter real P0 = 1.5 + 0.25, parameter real P1 = 1.0 + 1.0, parameter real P2 = -2.0);\nendclass\nmodule top(output logic o);\n  C c;\n  assign o = 1\'b0;\nendmodule\n', ps3)

# G4: the read at assignments (whole case verdict + dumps)
for tk in ('real', 'int', 'untyped', 'sreal', 'rtime'):
    t = TYPES[tk]
    for vk, e in (('whole', '1.5 + 0.5'), ('frac', '1.5 + 0.25'), ('negw', '-2.0'), ('negf', '-0.75'), ('lit', '2.0'), ('litf', '1.75')):
        case(f'G4_ca_{tk}_{vk}', f'module top(output logic [31:0] o);\n{decl("localparam", t, "P", e)}  assign o = P;\nendmodule\n', ['P'])
        case(f'G4_nda_{tk}_{vk}', f'module top(output logic [31:0] o);\n{decl("localparam", t, "P", e)}  wire [31:0] w = P;\n  assign o = w;\nendmodule\n', ['P'])
        case(f'G4_caop_{tk}_{vk}', f'module top(output logic [31:0] o);\n{decl("localparam", t, "P", e)}  assign o = P + 1;\nendmodule\n', ['P'])
    for vk, e in (('whole', '1.5 + 0.5'), ('frac', '1.5 + 0.25')):
        case(f'G4_ndar_{tk}_{vk}', f'module top(output real o);\n{decl("localparam", t, "P", e)}  real w;\n  assign w = P;\n  assign o = w;\nendmodule\n', ['P'])
        case(f'G4_alw_{tk}_{vk}', f'module top(output logic [31:0] o);\n{decl("localparam", t, "P", e)}  always_comb o = P;\nendmodule\n', ['P'])
