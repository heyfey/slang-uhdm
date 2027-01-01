#!/usr/bin/env python3
"""mk1.py <root>: the verifier's held-out grid of pass 879 (groups A, F, W, R, C, S)."""
import os, sys
root = sys.argv[1]
cells = {}

# A: source form x reader declaration (bare read, unread, module)
srcs = {
    's01_real_frac': 'parameter real P = 2.5;',
    's02_real_whole': 'parameter real P = 2.0;',
    's03_real_expr_whole': 'parameter real P = 1.5 * 2;',
    's04_real_expr_frac': 'parameter real P = 1.0 / 4;',
    's05_int': 'parameter P = 5;',
    's06_hex8': "parameter P = 8'hA5;",
    's07_unsized_hex': "parameter P = 'h1f;",
    's08_integer_typed': 'parameter integer P = 12;',
    's09_string': 'parameter P = "AB";',
    's10_real_neg_whole': 'parameter real P = -2.0;',
    's11_real_neg_frac': 'parameter real P = -2.5;',
    's12_real_5e9': 'parameter real P = 5.0e9;',
    's13_real_1e17': 'parameter real P = 1.0e17;',
    's14_untyped_real': 'parameter P = 2.5;',
    's15_neg_int': 'parameter P = -3;',
    's16_hex64': "parameter P = 64'h1_0000_0000;",
    's17_ranged_src': "parameter [7:0] P = 8'd200;",
    's18_bin4': "parameter P = 4'b1010;",
    's19_untyped_real_whole': 'parameter P = 3.0;',
    's20_unsized_dec': "parameter P = 'd7;",
    's21_sized_dec': "parameter P = 16'd500;",
    's22_signed_hex': "parameter P = 8'shF0;",
}
readers = '''  localparam U = P;
  localparam real R = P;
  localparam realtime T = P;
  localparam shortreal SR = P;
  localparam integer I = P;
  localparam int N = P;
  localparam [7:0] B8 = P;
  localparam [63:0] B64 = P;
  localparam logic [3:0] L4 = P;
  localparam signed [7:0] S8 = P;
  localparam t16 TD = P;
  parameter UP = P;
'''
for k, s in srcs.items():
    cells[f'A/{k}'] = f'''module top;
  typedef logic [15:0] t16;
  {s}
{readers}endmodule
'''

# F: initializer form x source (readers untyped, real, [63:0], unread)
fsrc = {'r25': 'parameter real P = 2.5;', 'r20': 'parameter real P = 2.0;',
        'hA5': "parameter P = 8'hA5;", 'u1f': "parameter P = 'h1f;"}
forms = {'paren': '(P)', 'plus0': 'P + 0', 'neg': '-P', 'cond': "(1 ? P : 0)"}
for sk, s in fsrc.items():
    for fk, f in forms.items():
        cells[f'F/{sk}_{fk}'] = f'''module top;
  {s}
  localparam U = {f};
  localparam real R = {f};
  localparam [63:0] W = {f};
endmodule
'''
    cells[f'F/{sk}_hop3'] = f'''module top;
  {s}
  localparam H1 = P;
  localparam H2 = H1;
  localparam H3 = H2;
  localparam real R1 = P;
  localparam real R2 = R1;
  localparam real R3 = R2;
  localparam [63:0] W1 = P;
  localparam [63:0] W2 = W1;
  localparam [63:0] W3 = W2;
endmodule
'''
    # a reader declared BEFORE its source is not legal in a module; a reader in a
    # generate block reading a module parameter, and a package source read by a module
    cells[f'F/{sk}_genif'] = f'''module top;
  {s}
  if (1) begin : g
    localparam U = P;
    localparam real R = P;
    localparam [63:0] W = P;
  end
endmodule
'''
    cells[f'F/{sk}_genfor'] = f'''module top;
  {s}
  for (genvar i = 0; i < 3; i++) begin : g
    localparam U = P;
    localparam real R = P;
    localparam [63:0] W = P;
  end
endmodule
'''
    cells[f'F/{sk}_sub_override'] = f'''module sub;
  {s}
  localparam U = P;
  localparam real R = P;
  localparam [63:0] W = P;
endmodule
module top;
  sub #(.P({'3.5' if sk.startswith('r') else "8'h3c"})) a();
  sub b();
endmodule
'''
    cells[f'F/{sk}_defparam'] = f'''module sub;
  {s}
  localparam U = P;
  localparam real R = P;
  localparam [63:0] W = P;
endmodule
module top;
  sub a();
  defparam a.P = {'4.0' if sk.startswith('r') else "8'h11"};
endmodule
'''
    cells[f'F/{sk}_iface'] = f'''interface ifc;
  {s}
  localparam U = P;
  localparam real R = P;
  localparam [63:0] W = P;
endinterface
module top;
  ifc i();
endmodule
'''
    cells[f'F/{sk}_reader_override'] = f'''module sub;
  {s}
  parameter U = P;
  parameter real R = P;
  parameter [63:0] W = P;
endmodule
module top;
  sub #(.U(7), .R(1.25), .W(9)) a();
endmodule
'''
    cells[f'F/{sk}_pkg_reader'] = f'''package pk;
  {s}
  localparam U = P;
  localparam real R = P;
  localparam [63:0] W = P;
endpackage
module top;
  localparam real X = pk::R;
endmodule
'''
    cells[f'F/{sk}_class'] = f'''class C;
  {s.replace('parameter', 'localparam')}
  localparam U = P;
  localparam real R = P;
  localparam [63:0] W = P;
endclass
module top;
  C c;
endmodule
'''

# W: whether and how the reader is read
wsrc = {'u1f': ("parameter P = 'h1f;", 'localparam RD = P;'),
        'hA5': ("parameter P = 8'hA5;", 'localparam [63:0] RD = P;'),
        'r20': ('parameter real P = 2.0;', 'localparam real RD = P;'),
        'r25': ('parameter real P = 2.5;', 'localparam real RD = P;'),
        'u1fu': ("parameter P = 'h1f;", 'localparam RD = P;')}
reads = {
    'ca8': ('output logic [7:0] o', 'assign o = RD;'),
    'ca32': ('output logic [31:0] o', 'assign o = RD;'),
    'ca64': ('output logic [63:0] o', 'assign o = RD;'),
    'ca2w': ('output logic [7:0] o, output logic [63:0] o2', 'assign o = RD;\n  assign o2 = RD;'),
    'cmp': ('output logic o', 'assign o = RD > 3;'),
    'proc': ('output logic [15:0] o', 'always_comb o = RD;'),
    'port': ('output logic [15:0] o', 'sub s(.i(RD), .o(o));'),
    'gencond': ('output logic o', 'if (RD > 1) begin : g\n    assign o = 1;\n  end'),
    'paraminit': ('output logic [15:0] o', 'localparam Z = RD + 1;'),
    'range': ('output logic o', 'logic [RD:0] v;\n  assign o = v[0];'),
    'disp': ('output logic o', 'initial $display(RD);'),
    'none': ('output logic o', ''),
}
for sk, (s, r) in wsrc.items():
    for rk, (port, body) in reads.items():
        if sk.startswith('r') and rk == 'range':
            continue
        sub = 'module sub(input logic [15:0] i, output logic [15:0] o);\n  assign o = i;\nendmodule\n' if rk == 'port' else ''
        cells[f'W/{sk}_{rk}'] = f'''{sub}module top({port});
  {s}
  {r}
  {body}
endmodule
'''

# R: the reader's declaration for an unsized source with a read; order of the drains (chains)
cells['R/o01_chain3_unsized_unread'] = '''module top;
  parameter P = 'h1f;
  localparam A = P;
  localparam B = A;
  localparam C = B;
endmodule
'''
cells['R/o02_chain3_unsized_mid_read'] = '''module top(output logic [7:0] o);
  parameter P = 'h1f;
  localparam A = P;
  localparam B = A;
  localparam C = B;
  assign o = B;
endmodule
'''
cells['R/o03_chain3_unsized_last_read'] = '''module top(output logic [7:0] o);
  parameter P = 'h1f;
  localparam A = P;
  localparam B = A;
  localparam C = B;
  assign o = C;
endmodule
'''
cells['R/o04_chain_bound'] = '''module top(output logic o);
  parameter P = 'h3;
  localparam A = P;
  localparam B = A;
  logic [B:0] v;
  assign o = v[0];
endmodule
'''
cells['R/o05_chain_real_varinit'] = '''module top;
  parameter real P = 2.0;
  localparam real A = P;
  localparam real B = A;
  real v = B;
endmodule
'''
cells['R/o06_chain_str_ranged'] = '''module top;
  localparam [64:1] P = "T";
  localparam A = P;
  localparam [64:1] B = A;
endmodule
'''
cells['R/o07_gen_before_src'] = '''module top;
  if (1) begin : g
    localparam A = B;
    localparam B = 'h1f;
  end
endmodule
'''
cells['R/o08_pkg_chain_unsized'] = '''package pk;
  parameter P = 'h1f;
  localparam A = P;
endpackage
module top;
  localparam B = pk::A;
  localparam C = pk::P;
endmodule
'''
cells['R/o09_unsized_two_instances'] = '''module sub #(parameter P = 'h1f);
  localparam A = P;
endmodule
module top;
  sub a();
  sub #(.P('h7)) b();
  sub #(.P(8'h7)) c();
endmodule
'''

# C: § realCaArm879: operator x operand values x left side
ca = [
    ('mul1000', 'logic [63:0]', 'P * 1000'),
    ('mulpp', 'logic [63:0]', 'P * Q'),
    ('big53', 'logic [63:0]', 'B * B'),
    ('big31', 'logic [63:0]', 'B * 1'),
    ('sub_neg', 'logic [63:0]', 'P - 5'),
    ('lit_minus', 'logic [63:0]', '5 - P'),
    ('div_odd', 'logic [63:0]', 'Q / 2'),
    ('div_even', 'logic [63:0]', 'P / 2'),
    ('pow', 'logic [63:0]', 'P ** 2'),
    ('frac_beside', 'logic [63:0]', 'F + P'),
    ('cmp', 'logic', 'P > 1'),
    ('uminus', 'logic [63:0]', '-P'),
    ('cond', 'logic [63:0]', '(P > 1) ? P : Q'),
    ('real_lit', 'logic [63:0]', '2.0 * P'),
    ('sum_pp', 'logic [63:0]', 'P + Q'),
    ('lhs_real', 'real', 'P * 1000'),
    ('lhs_w8', 'logic [7:0]', 'P * 1000'),
    ('lhs_int', 'int', 'P * 1000'),
    ('lhs_integer_sub', 'integer', 'P - 5'),
    ('chain', 'logic [63:0]', 'C * 3'),
    ('plus_neg', 'logic [63:0]', 'N + 1'),
    ('mul_neg', 'logic [63:0]', 'N * 2'),
    ('paren', 'logic [63:0]', '(P + 1) * 2'),
    ('untyped_whole', 'logic [63:0]', 'U * 4'),
    ('mixed_int_param', 'logic [63:0]', 'P * K'),
]
for k, lhs, e in ca:
    cells[f'C/{k}'] = f'''module top(output {lhs} o);
  parameter real P = 2.0;
  parameter real Q = 3.0;
  parameter real F = 0.5;
  parameter real B = 1.0e10;
  parameter real N = -4.0;
  parameter U = 6.0;
  parameter K = 7;
  localparam real C = P;
  assign o = {e};
endmodule
'''
cells['C/realvar'] = '''module top(output logic [63:0] o);
  real r = 2.0;
  assign o = r * 1000;
endmodule
'''
cells['C/realport'] = '''module sub(input real i, output logic [63:0] o);
  assign o = i * 1000;
endmodule
module top(output logic [63:0] o);
  sub s(.i(2.0), .o(o));
endmodule
'''
cells['C/funcres'] = '''module top(output logic [63:0] o);
  function automatic real f(); return 2.0; endfunction
  assign o = f() * 1000;
endmodule
'''
cells['C/sub_override'] = '''module sub #(parameter real P = 2.0) (output logic [63:0] o);
  assign o = P * 1000;
endmodule
module top(output logic [63:0] o1, output logic [63:0] o2);
  sub a(.o(o1));
  sub #(.P(3.0)) b(.o(o2));
endmodule
'''
cells['C/genfor'] = '''module top(output logic [63:0] o [3]);
  parameter real P = 2.0;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = P * 1000;
  end
endmodule
'''
cells['C/netdecl'] = '''module top(output logic [63:0] o);
  parameter real P = 2.0;
  wire [63:0] w = P * 1000;
  assign o = w;
endmodule
'''

# S: ranged string literal
strs = {
    'shorter': 'localparam [8*4:1] S = "ab";',
    'exact': 'localparam [8*2:1] S = "ab";',
    'longer': 'localparam [8*2:1] S = "abcd";',
    'empty': 'localparam [8*4:1] S = "";',
    'escape': 'localparam [8*4:1] S = "a\\n";',
    'stringtyped': 'localparam string S = "ab";',
    'param': 'parameter [8*4:1] S = "ab";',
    'zero_based': 'localparam [31:0] S = "ab";',
    'signed_rng': 'localparam signed [31:0] S = "ab";',
    'logic_typed': 'localparam logic [31:0] S = "ab";',
}
for k, s in strs.items():
    cells[f'S/{k}'] = f'''module top;
  {s}
  localparam RU = S;
  localparam [8*6:1] RW = S;
endmodule
'''
cells['S/override'] = '''module sub;
  parameter [8*4:1] S = "ab";
  localparam RU = S;
endmodule
module top;
  sub #(.S("xyz")) a();
endmodule
'''
cells['S/genfor'] = '''module top;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam [8*4:1] S = "ab";
  end
endmodule
'''
cells['S/read_ca'] = '''module top(output logic [31:0] o);
  localparam [8*4:1] S = "ab";
  assign o = S;
endmodule
'''
cells['S/read_ca_narrow'] = '''module top(output logic [7:0] o);
  localparam [8*4:1] S = "ab";
  assign o = S;
endmodule
'''

for k, v in cells.items():
    d = os.path.join(root, k)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(v)
print(len(cells))
