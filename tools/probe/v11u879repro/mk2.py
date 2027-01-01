#!/usr/bin/env python3
"""mk2.py <root>: group FT (what golden folds: expression x position) and C2
(§ realCaArm879's size at the left side's width).  Writes <cell>/dut.sv and
<cell>/map.txt (line col expr-id expression) for the FT cells."""
import os, sys, json
root = sys.argv[1]
exprs = [
    ('e01_lit_lit', '1 + 2'), ('e02_par_lit', 'A + 1'), ('e03_par_par', 'A + B'),
    ('e04_unary', '-A'), ('e05_cond', 'A > 1 ? 4 : 5'), ('e06_concat', '{A[1:0], 2\'b01}'),
    ('e07_repl', '{2{2\'b10}}'), ('e08_shift', 'A << 2'), ('e09_cmp', 'A == 3'),
    ('e10_clog2', '$clog2(A)'), ('e11_bits', '$bits(A)'), ('e12_signed', '$signed(A)'),
    ('e13_countones', '$countones(A)'), ('e14_userfn', 'f(A)'), ('e15_select', 'A[1:0]'),
    ('e16_cast', 'int\'(A)'), ('e17_bare', 'A'),
]
head = '''module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
'''
pos = {
    'p01_param': lambda n, e: f'  parameter X{n} = {e};',
    'p02_localparam': lambda n, e: f'  localparam L{n} = {e};',
    'p03_ca': lambda n, e: f'  wire [31:0] w{n}; assign w{n} = {e};',
    'p04_netdecl': lambda n, e: f'  wire [31:0] n{n} = {e};',
    'p05_varinit': lambda n, e: f'  logic [31:0] v{n} = {e};',
    'p06_range': lambda n, e: f'  logic [{e}:0] r{n};',
    'p07_port': lambda n, e: f'  sub s{n}(.i({e}));',
    'p08_gencond': lambda n, e: f'  if ({e}) begin : g{n} wire x; end',
    'p09_delay': lambda n, e: f'  wire d{n}; assign #({e}) d{n} = 1\'b0;',
    'p10_proc': lambda n, e: f'  logic [31:0] q{n}; always_comb q{n} = {e};',
    'p11_caseitem': lambda n, e: f'  logic c{n}; always_comb case (sel) {e}: c{n} = 1; default: c{n} = 0; endcase',
}
for pk, fn in pos.items():
    lines = head.rstrip('\n').split('\n')
    mp = []
    for i, (ek, e) in enumerate(exprs):
        l = fn(i, e)
        # the expression's column: its last occurrence in the line (after the declared name)
        col = l.rfind(e) + 1
        lines.append(l)
        mp.append((len(lines), col, ek, e))
    lines.append('endmodule')
    d = os.path.join(root, 'FT', pk)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write('\n'.join(lines) + '\n')
    open(os.path.join(d, 'map.txt'), 'w').write('\n'.join(f'{a} {b} {c} {e}' for a, b, c, e in mp) + '\n')

# C2: § realCaArm879 at the left side's width
lhs = [('w8', 'logic [7:0]'), ('w16', 'logic [15:0]'), ('int', 'int'), ('integer', 'integer'),
       ('s8', 'logic signed [7:0]'), ('w64', 'logic [63:0]'), ('w1', 'logic'), ('rl', 'real')]
rhs = [('m1000', 'P * 1000'), ('m100', 'P * 100'), ('sub5', 'P - 5'), ('lit2000', '2000'),
       ('iop', 'K * 1000')]
for lk, lt in lhs:
    for rk, r in rhs:
        d = os.path.join(root, 'C2', f'{lk}_{rk}')
        os.makedirs(d, exist_ok=True)
        open(os.path.join(d, 'dut.sv'), 'w').write(f'''module top(output {lt} o);
  parameter real P = 2.0;
  parameter K = 2;
  assign o = {r};
endmodule
''')
print('ok')
