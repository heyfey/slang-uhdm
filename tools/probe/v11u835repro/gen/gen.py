import os, sys
root = sys.argv[1]
cells = {}
# ---------------- M1: Value round trip of a typed parameter's read
def m1(name, pre, mod_hdr, body, post=''):
    cells['M1/'+name] = pre + mod_hdr + body + 'endmodule\n' + post
H32 = 'module top(output logic [31:0] o);\n'
# A: place of the declaration (int, 4'b1010, whole read into 32 bits)
m1('a01_unit', "parameter int P = 4'b1010;\n", H32, '  assign o = P;\n')
m1('a02_pkg_scoped', "package pk;\n  parameter int P = 4'b1010;\nendpackage\n", H32, '  assign o = pk::P;\n')
m1('a03_pkg_import', "package pk;\n  parameter int P = 4'b1010;\nendpackage\nimport pk::*;\n", H32, '  assign o = P;\n')
m1('a04_mod_port_param', '', "module top #(parameter int P = 4'b1010)(output logic [31:0] o);\n", '  assign o = P;\n')
m1('a05_mod_localparam', '', H32, "  localparam int P = 4'b1010;\n  assign o = P;\n")
m1('a06_gen_localparam', '', H32, "  if (1) begin : g\n    localparam int P = 4'b1010;\n    assign o = P;\n  end\n")
m1('a07_unit_localparam', "localparam int P = 4'b1010;\n", H32, '  assign o = P;\n')
m1('a08_unit_untyped_sized', "parameter P = 4'b1010;\n", H32, '  assign o = P;\n')
m1('a09_iface_param', "interface ifc;\n  parameter int P = 4'b1010;\n  logic [31:0] w;\n  assign w = P;\nendinterface\n", H32, '  ifc i();\n  assign o = i.w;\n')
m1('a10_pkg_hex', "package pk;\n  parameter logic [7:0] P = 8'hA5;\nendpackage\n", 'module top(output logic [15:0] o);\n', '  assign o = pk::P;\n')
m1('a11_unit_hex_ctl', "parameter logic [7:0] P = 8'hA5;\n", 'module top(output logic [15:0] o);\n', '  assign o = P;\n')
# B: type of the $unit parameter (8'hA5 into 32 bits)
for n, t in [('b01_int','int'),('b02_integer','integer'),('b03_byte','byte'),('b04_shortint','shortint'),
             ('b05_longint','longint'),('b06_bit4','bit [3:0]'),('b07_logic8','logic [7:0]'),('b08_logic8s','logic signed [7:0]'),
             ('b09_logic33','logic [32:0]'),('b10_logic65','logic [64:0]'),('b11_bit1','bit'),('b12_logic64','logic [63:0]')]:
    m1(n, "parameter %s P = 8'hA5;\n" % t, H32, '  assign o = P;\n')
m1('b13_typedef', "typedef logic [7:0] u8_t;\nparameter u8_t P = 8'hA5;\n", H32, '  assign o = P;\n')
m1('b14_enum', "typedef enum logic [7:0] {A = 8'hA5, B = 8'h01} e_t;\nparameter e_t P = A;\n", H32, '  assign o = P;\n')
m1('b15_struct', "typedef struct packed {logic [3:0] a; logic [3:0] b;} s_t;\nparameter s_t P = 8'hA5;\n", H32, '  assign o = P;\n')
m1('b16_time', "parameter time P = 8'hA5;\n", 'module top(output logic [63:0] o);\n', '  assign o = P;\n')
# C: literal form (int $unit parameter into 32 bits)
for n, l in [('c01_plain_dec','5'),('c02_neg','-3'),('c03_signed_hex',"8'sh85"),('c04_unsized_hex',"'h7f"),
             ('c05_unsized_bin',"'b1"),('c06_bin_xz',"4'bx1z0"),('c07_expr','3 + 4'),('c08_z',"'z"),('c09_hex_full',"32'hFFFF_FFFF"),
             ('c10_oct_x',"8'o7x"),('c11_dec_sized',"8'd200"),('c12_bin_wide',"40'b1")]:
    m1(n, "parameter int P = %s;\n" % l, H32, '  assign o = P;\n')
m1('c13_other_param', "parameter int Q = 4;\nparameter int P = Q * 2;\n", H32, '  assign o = P;\n')
# D: where it is read (logic [7:0] P = 8'hA5)
U8 = "parameter logic [7:0] P = 8'hA5;\n"
m1('d01_narrow', U8, 'module top(output logic [3:0] o);\n', '  assign o = P;\n')
m1('d02_wide', U8, 'module top(output logic [15:0] o);\n', '  assign o = P;\n')
m1('d03_signed_lhs', U8, 'module top(output logic signed [15:0] o);\n', '  assign o = P;\n')
m1('d04_concat_lhs', U8, 'module top(output logic [3:0] o, output logic [3:0] p);\n', '  assign {o, p} = P;\n')
m1('d05_operand', U8, 'module top(output logic [15:0] o);\n', '  assign o = P + 1;\n')
m1('d06_select_read', U8, 'module top(output logic [3:0] o);\n', '  assign o = P[3:0];\n')
m1('d07_port_conn', U8 + "module sink(input logic [15:0] d, output logic [15:0] q);\n  assign q = d;\nendmodule\n", 'module top(output logic [15:0] o);\n', '  sink u(.d(P), .q(o));\n')
m1('d08_always_comb', U8, 'module top(output logic [15:0] o);\n', '  always_comb o = P;\n')
m1('d09_always_ff', U8, 'module top(input logic clk, output logic [15:0] o);\n', '  always_ff @(posedge clk) o <= P;\n')
m1('d10_var_init', U8, 'module top(output logic [15:0] o);\n', '  logic [15:0] v = P;\n  assign o = v;\n')
m1('d11_localparam_same', U8, 'module top(output logic [15:0] o);\n', '  localparam logic [7:0] L = P;\n  assign o = L;\n')
m1('d12_localparam_narrow', U8, 'module top(output logic [15:0] o);\n', '  localparam logic [3:0] L = P;\n  assign o = L;\n')
m1('d13_localparam_int', U8, 'module top(output logic [15:0] o);\n', '  localparam int L = P;\n  assign o = L;\n')
m1('d14_localparam_expr', U8, 'module top(output logic [15:0] o);\n', '  localparam int L = P + 0;\n  assign o = L;\n')
m1('d15_localparam_untyped', U8, 'module top(output logic [15:0] o);\n', '  localparam L = P;\n  assign o = L;\n')
m1('d16_param_override', U8 + "module sub #(parameter logic [7:0] Q = 0)(output logic [15:0] q);\n  assign q = Q;\nendmodule\n", 'module top(output logic [15:0] o);\n', '  sub #(.Q(P)) u(.q(o));\n')
m1('d17_case_item', U8, 'module top(input logic [7:0] s, output logic o);\n', '  always_comb case (s)\n    P: o = 1;\n    default: o = 0;\n  endcase\n')
m1('d18_gen_cond', U8, 'module top(output logic [15:0] o);\n', "  if (P == 8'hA5) begin : g\n    assign o = P;\n  end\n")
m1('d19_implicit_net', U8, 'module top(output logic [15:0] o);\n', '  assign w = P;\n  assign o = w;\n')
m1('d20_two_inst', U8 + "module sub(output logic [15:0] q);\n  assign q = P;\nendmodule\n", 'module top(output logic [15:0] o, output logic [15:0] p);\n', '  sub u1(.q(o));\n  sub u2(.q(p));\n')
m1('d21_genfor', U8, 'module top(output logic [15:0] o [3]);\n', '  for (genvar i = 0; i < 3; i++) begin : g\n    assign o[i] = P;\n  end\n')
m1('d22_func_arg', U8, 'module top(output logic [15:0] o);\n', '  function automatic logic [15:0] f(logic [15:0] x); return x; endfunction\n  assign o = f(P);\n')
m1('d23_localparam_twice', U8, 'module top(output logic [15:0] o, output logic [15:0] p);\n', '  localparam logic [7:0] L = P;\n  assign o = L;\n  assign p = P;\n')
m1('d24_net_decl_assign', U8, 'module top(output logic [15:0] o);\n', '  wire [15:0] w = P;\n  assign o = w;\n')
m1('d25_unit_bin_lp_int', "parameter logic [3:0] P = 4'b1x10;\n", 'module top(output logic [15:0] o);\n', '  localparam int L = P;\n  assign o = L;\n')
m1('d26_localparam_param_kw', U8, 'module top #(parameter int L = P)(output logic [15:0] o);\n', '  assign o = L;\n')

# ---------------- M2: range-query bound copy
def m2(name, hdr, body, pre=''):
    cells['M2/'+name] = pre + hdr + body + 'endmodule\n'
HQ = 'module top(input logic [7:0] a, output logic [31:0] q);\n'
for f in ['left','right','low','high']:
    m2('f_%s' % f, HQ, '  logic [7:0] arr;\n  assign arr = a;\n  assign q = $%s(arr);\n' % f)
    m2('f_%s_asc' % f, HQ, '  logic [0:7] arr;\n  assign arr = a;\n  assign q = $%s(arr);\n' % f)
    m2('f_%s_dim1' % f, HQ, '  logic [7:0] arr;\n  assign arr = a;\n  assign q = $%s(arr, 1);\n' % f)
for n, d in [('d01_bit','bit [7:0] arr;'),('d02_reg','reg [7:0] arr;'),('d03_wire','wire [7:0] arr;'),
             ('d04_signed','logic signed [7:0] arr;'),('d05_neg','logic [3:-2] arr;'),('d06_expr','logic [2*4-1:0] arr;'),
             ('d07_based','logic [8\'d7:0] arr;'),('d08_unpacked','logic arr [7:0];'),('d09_unpacked_asc','logic arr [0:7];'),
             ('d10_unp_size','logic arr [8];'),('d11_int','int arr;'),('d12_packed2_d1','logic [3:0][7:0] arr;'),
             ('d13_struct','struct packed {logic [7:0] x;} arr;'),('d14_wire_impl','wire [7:0] arr;'),('d15_mixed','logic [7:0] arr [0:3];'),
             ('d16_large','logic [100:0] arr;'), ('d17_zero_lead', 'logic [07:00] arr;')]:
    m2(n, HQ, '  %s\n  assign q = $left(arr);\n' % d)
m2('d18_mixed_dim2', HQ, '  logic [7:0] arr [0:3];\n  assign q = $left(arr, 2);\n')
m2('d19_packed2_dim2', HQ, '  logic [3:0][7:0] arr;\n  assign q = $right(arr, 2);\n')
m2('d20_port', 'module top(input logic [5:2] arr, output logic [31:0] q);\n', '  assign q = $left(arr);\n')
m2('d21_pkg_var', 'module top(input logic [7:0] a, output logic [31:0] q);\n', '  assign q = $left(pk::arr);\n', pre='package pk;\n  logic [9:4] arr;\nendpackage\n')
m2('d22_gen_var', HQ, '  if (1) begin : g\n    logic [9:4] arr;\n    assign q = $left(arr);\n  end\n')
m2('d23_genfor', 'module top(output logic [31:0] q [3]);\n', '  logic [9:4] arr;\n  for (genvar i = 0; i < 3; i++) begin : g\n    assign q[i] = $left(arr);\n  end\n')
m2('d24_iface', 'module top(output logic [31:0] q);\n', '  ifc i();\n  assign q = $left(i.arr);\n', pre='interface ifc;\n  logic [9:4] arr;\nendinterface\n')
m2('d25_two_decl', HQ, '  logic [9:4] arr, brr;\n  assign q = $left(brr);\n')
# read sites
LA = '  logic [9:4] arr;\n'
m2('r01_narrow', 'module top(output logic [2:0] q);\n', LA + '  assign q = $left(arr);\n')
m2('r02_signed_lhs', 'module top(output logic signed [7:0] q);\n', LA + '  assign q = $left(arr);\n')
m2('r03_int_lhs', 'module top(output int q);\n', LA + '  assign q = $left(arr);\n')
m2('r04_operand', 'module top(output logic [7:0] q);\n', LA + '  assign q = $left(arr) + 1;\n')
m2('r05_always_comb', 'module top(output logic [7:0] q);\n', LA + '  always_comb q = $left(arr);\n')
m2('r06_localparam', 'module top(output logic [7:0] q);\n', LA + '  localparam int L = $left(arr);\n  assign q = L;\n')
m2('r07_var_init', 'module top(output logic [7:0] q);\n', LA + '  logic [7:0] v = $left(arr);\n  assign q = v;\n')
m2('r08_port_conn', 'module top(output logic [7:0] q);\n', LA + '  sink u(.d($left(arr)), .q(q));\n', pre='module sink(input logic [7:0] d, output logic [7:0] q);\n  assign q = d;\nendmodule\n')
m2('r09_concat_lhs', 'module top(output logic [3:0] q, output logic [3:0] p);\n', LA + '  assign {q, p} = $left(arr);\n')
m2('r10_select_lhs', 'module top(output logic [7:0] q);\n', LA + '  assign q[3:0] = $left(arr);\n')
m2('r11_two_inst', 'module top(output logic [7:0] q, output logic [7:0] p);\n', '  sub u1(.q(q));\n  sub u2(.q(p));\n', pre='module sub(output logic [7:0] q);\n  logic [9:4] arr;\n  assign q = $left(arr);\nendmodule\n')
m2('r12_dim_lit_2', HQ, '  logic [3:0][9:4] arr;\n  assign q = $low(arr, 2);\n')
m2('r13_wire_init', 'module top(output logic [7:0] q);\n', LA + '  wire [7:0] w = $left(arr);\n  assign q = w;\n')
m2('r14_size_ctl', 'module top(output logic [7:0] q);\n', LA + '  assign q = $size(arr);\n')
m2('r15_lhs64', 'module top(output logic [63:0] q);\n', LA + '  assign q = $left(arr);\n')
m2('r16_lhs65', 'module top(output logic [64:0] q);\n', LA + '  assign q = $left(arr);\n')

# ---------------- M3: adjustSize of a cloned constant at its target
def m3(name, hdr, body, pre=''):
    cells['M3/'+name] = pre + hdr + body + 'endmodule\n'
HV = 'module top(input logic [15:0] t, output logic [15:0] y);\n'
for n, ty in [('t01_logic4','logic [3:0]'),('t02_bit4','bit [3:0]'),('t03_int','int'),('t04_integer','integer'),
              ('t05_byte','byte'),('t06_shortint','shortint'),('t07_logic4s','logic signed [3:0]'),('t08_longint','longint'),
              ('t09_logic1','logic'),('t10_logic65','logic [64:0]'),('t11_reg4','reg [3:0]'),('t12_bit1','bit'),
              ('t13_packed2','logic [1:0][1:0]')]:
    m3(n, HV, '  %s x = 8\'h42;\n  assign y = x ^ t;\n' % ty)
m3('t14_enum', HV, "  typedef enum logic [3:0] {A, B} e_t;\n  e_t x = 4'h1;\n  assign y = x ^ t;\n")
m3('t15_struct', HV, "  typedef struct packed {logic [1:0] a; logic [1:0] b;} s_t;\n  s_t x = 8'h42;\n  assign y = x ^ t;\n")
m3('t16_real', HV, "  real x = 8'h42;\n  assign y = t;\n")
for n, l in [('l01_bin',"8'b0100_0010"),('l02_oct',"8'o102"),('l03_dec',"8'd66"),('l04_unsized_hex',"'h42"),('l05_unsized_bin',"'b1000010"),
             ('l06_plain','66'),('l07_ones',"'1"),('l08_bx',"2'bx1"),('l09_neg',"-8'sd3"),('l10_unsized_oct',"'o102"),
             ('l11_signed_hex',"8'sh42"),('l12_hz',"8'hz2"),('l13_expr',"8'h40 + 8'h2"),('l14_unsized_dec',"'d66"),('l15_bin_short',"2'b10")]:
    m3(n, HV, '  logic [3:0] x = %s;\n  assign y = x ^ t;\n' % l)
# place of the variable
m3('p01_pkg_var', HV, '  assign y = pk::x ^ t;\n', pre="package pk;\n  logic [3:0] x = 8'h42;\nendpackage\n")
m3('p02_iface_var', HV, '  ifc i();\n  assign y = i.x ^ t;\n', pre="interface ifc;\n  logic [3:0] x = 8'h42;\nendinterface\n")
m3('p03_func_local', HV, "  function automatic logic [15:0] f(); logic [3:0] x = 8'h42; return x; endfunction\n  assign y = f() ^ t;\n")
m3('p04_proc_local', HV, "  always_comb begin : b\n    logic [3:0] x = 8'h42;\n    y = x ^ t;\n  end\n")
m3('p05_gen_if', HV, "  if (1) begin : g\n    logic [3:0] x = 8'h42;\n    assign y = x ^ t;\n  end\n")
m3('p06_gen_for', 'module top(input logic [15:0] t, output logic [15:0] y [3]);\n', "  for (genvar i = 0; i < 3; i++) begin : g\n    logic [3:0] x = 8'h42;\n    assign y[i] = x ^ t;\n  end\n")
m3('p07_net_init', HV, "  wire [3:0] x = 8'h42;\n  assign y = x ^ t;\n")
m3('p08_two_inst', 'module top(input logic [15:0] t, output logic [15:0] y, output logic [15:0] z);\n', '  sub u1(.t(t), .y(y));\n  sub u2(.t(t), .y(z));\n', pre="module sub(input logic [15:0] t, output logic [15:0] y);\n  logic [3:0] x = 8'h42;\n  assign y = x ^ t;\nendmodule\n")
m3('p09_class', HV, "  class C;\n    logic [3:0] x = 8'h42;\n  endclass\n  assign y = t;\n")
m3('p10_static_var', HV, "  static logic [3:0] x = 8'h42;\n  assign y = x ^ t;\n")
m3('p11_two_decl', HV, "  logic [3:0] w = 8'h41, x = 8'h42;\n  assign y = x ^ w ^ t;\n")
m3('p12_unpacked', HV, "  logic [3:0] x [2] = '{8'h42, 8'h43};\n  assign y = x[0] ^ t;\n")
m3('p13_const_var', HV, "  const logic [3:0] x = 8'h42;\n  assign y = x ^ t;\n")
m3('p14_var_read_whole', 'module top(output logic [15:0] y);\n', "  logic [3:0] x = 8'h42;\n  assign y = x;\n")
# read half: a never-written variable read whole at a cont_assign
HR = lambda w: 'module top(output logic [%d:0] out);\n' % (w-1)
for n, d, w in [('k01_int_3',"int value = 3;",4),('k02_int_tick_d',"int value = 'd3;",4),('k03_int_hex',"int value = 8'h3;",4),
                ('k04_integer',"integer value = 3;",4),('k05_shortint',"shortint value = 3;",4),('k06_longint',"longint value = 3;",4),
                ('k07_logic8',"logic [7:0] value = 3;",4),('k08_bit8',"bit [7:0] value = 3;",4),('k09_int_wide',"int value = 3;",40),
                ('k10_int_big',"int value = 300;",4),('k11_int_same',"int value = 3;",32),('k12_int_one',"int value = 1;",1),
                ('k13_int_signed_lhs',"int value = 3;",0),('k14_uint',"int unsigned value = 3;",4),('k15_logic8_17',"logic [7:0] value = 17;",4)]:
    if w == 0:
        m3(n, 'module top(output logic signed [3:0] out);\n', '  %s\n  assign out = value;\n' % d)
    else:
        m3(n, HR(w), '  %s\n  assign out = value;\n' % d)
m3('k16_written', 'module top(input logic clk, output logic [3:0] out);\n', '  int value = 3;\n  always_ff @(posedge clk) value <= value + 1;\n  assign out = value;\n')
m3('k17_operand', HR(4), '  int value = 3;\n  assign out = value + 1;\n')
m3('k18_always_comb', HR(4), '  int value = 3;\n  always_comb out = value;\n')
m3('k19_port_conn', HR(4), '  int value = 3;\n  sink u(.d(value), .q(out));\n', pre='module sink(input logic [3:0] d, output logic [3:0] q);\n  assign q = d;\nendmodule\n')
m3('k20_two_reads', 'module top(output logic [3:0] out, output logic [7:0] o2);\n', '  int value = 20;\n  assign out = value;\n  assign o2 = value;\n')
m3('k21_implicit_net', 'module top(output logic [3:0] out);\n', '  int value = 3;\n  assign w = value;\n  assign out = w;\n')
m3('k22_pkg_import', HR(4), '  import pk::*;\n  assign out = value;\n', pre='package pk;\n  const int value = 3;\nendpackage\n')
m3('k23_gen_for', 'module top(output logic [3:0] out [3]);\n', '  int value = 3;\n  for (genvar i = 0; i < 3; i++) begin : g\n    assign out[i] = value;\n  end\n')
m3('k24_two_inst', 'module top(output logic [3:0] o1, output logic [7:0] o2);\n', '  sub u1(.out(o1));\n  sub #(8) u2(.out(o2));\n', pre='module sub #(parameter W = 4)(output logic [W-1:0] out);\n  int value = 20;\n  assign out = value;\nendmodule\n')
m3('k25_init_expr', HR(4), '  int value = 2 + 1;\n  assign out = value;\n')
m3('k26_concat_lhs', 'module top(output logic [1:0] o1, output logic [1:0] o2);\n', '  int value = 3;\n  assign {o1, o2} = value;\n')
for k, v in cells.items():
    d = os.path.join(root, k)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(v)
print(len(cells))
