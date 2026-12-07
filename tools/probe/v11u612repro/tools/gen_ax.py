import os, sys
out = sys.argv[1]
C = {}
def T(decl, expr='A -> B', ty='int'):
    return f"module top(output int o);\n{decl}\n  localparam {ty} P = {expr};\n  assign o = P;\nendmodule\n"
# value / operand types
C['t_uint'] = T("  localparam int unsigned A = 5, B = 3;", ty='int unsigned')
C['t_integer'] = T("  localparam integer A = 5, B = 3;", ty='integer')
C['t_bit'] = T("  localparam bit A = 1, B = 0;", ty='bit')
C['t_l4_ceq'] = T("  localparam logic [3:0] A = 4'd5, B = 4'd3;", 'A === B', 'logic [3:0]')
C['t_l32_imp'] = T("  localparam logic [31:0] A = 5, B = 3;", 'A -> B', 'logic [31:0]')
C['t_l64_ceq'] = T("  localparam logic [63:0] A = 64'd5, B = 64'd3;", 'A !== B', 'logic [63:0]')
C['t_l65_ceq'] = T("  localparam logic [64:0] A = 65'd5, B = 65'd3;", 'A === B', 'logic [64:0]')
C['t_sv8_iff'] = T("  localparam logic signed [7:0] A = -8'sd5, B = 8'sd3;", 'A <-> B', 'logic signed [7:0]')
C['t_real_imp'] = T("  localparam real A = 1.5, B = 0.0;", 'A -> B', 'int')
C['t_xz_ceq'] = T("  localparam logic [3:0] A = 4'b1x0z;", "A === 4'b1x0z", 'int')
C['t_xz_weq'] = T("  localparam logic [3:0] A = 4'b1101;", "A ==? 4'b1x0z", 'int')
C['t_enum_imp'] = "module top(output int o);\n  typedef enum {E0, E1, E2} e_t;\n  localparam int P = E1 -> E0;\n  assign o = P;\nendmodule\n"
C['t_enum_p'] = "module top(output int o);\n  typedef enum {E0, E1, E2} e_t;\n  localparam e_t A = E2;\n  localparam int P = A === E2;\n  assign o = P;\nendmodule\n"
C['t_struct_ceq'] = "module top(output int o);\n  typedef struct packed {logic [3:0] a; logic [3:0] b;} s_t;\n  localparam s_t S = '{a: 5, b: 3};\n  localparam int P = S.a === S.b;\n  assign o = P;\nendmodule\n"
C['t_unit_imp'] = "localparam int U = 5;\nmodule top(output int o);\n  localparam int B = 3;\n  localparam int P = U -> B;\n  assign o = P;\nendmodule\n"
C['t_pkg_ops'] = "package pk;\n  localparam int A = 5, B = 3;\nendpackage\nmodule top(output int o);\n  localparam int P = pk::A -> pk::B;\n  assign o = P;\nendmodule\n"
C['t_typebits'] = "module top #(parameter type T = logic [3:0]) (output int o);\n  localparam int P = $bits(T) -> 1;\n  assign o = P;\nendmodule\n"
C['t_string_eq'] = "module top(output int o);\n  localparam string S = \"ab\";\n  localparam int P = (S == \"ab\") -> 1;\n  assign o = P;\nendmodule\n"
C['t_lit_only'] = T("", "5 === 3")
C['t_unsized_lit'] = T("  localparam int A = 5;", "A === 'x")
# places
C['p_body_param'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  parameter int P = A -> B;\n  assign o = P;\nendmodule\n"
C['p_hdr_default'] = "module top #(parameter int A = 5, parameter int B = 3, parameter int P = A -> B) (output int o);\n  assign o = P;\nendmodule\n"
C['p_child_lit'] = "module m #(parameter int A = 5, B = 3, P = A -> B) (output int o);\n  assign o = P;\nendmodule\nmodule top(output int o);\n  m #(.P(7)) u(o);\nendmodule\n"
C['p_child_expr_op'] = "module m #(parameter int P = 1) (output int o);\n  assign o = P;\nendmodule\nmodule top(output int o);\n  localparam int A = 5, B = 3;\n  m #(.P(A -> B)) u(o);\nendmodule\n"
C['p_child_parent_param'] = "module m #(parameter int P = 1) (output int o);\n  assign o = P;\nendmodule\nmodule top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int PP = A -> B;\n  m #(.P(PP)) u(o);\nendmodule\n"
C['p_child_default'] = "module m #(parameter int A = 5, B = 3) (output int o);\n  localparam int P = A -> B;\n  assign o = P;\nendmodule\nmodule top(output int o);\n  m u(o);\nendmodule\n"
C['p_child_ovr_operand'] = "module m #(parameter int A = 5, B = 3) (output int o);\n  localparam int P = A -> B;\n  assign o = P;\nendmodule\nmodule top(output int o);\n  m #(.A(0)) u(o);\nendmodule\n"
C['p_two_inst'] = "module m #(parameter int A = 5, B = 3) (output int o);\n  localparam int P = A === B;\n  assign o = P;\nendmodule\nmodule top(output int o1, o2);\n  m u1(o1);\n  m #(.B(5)) u2(o2);\nendmodule\n"
C['p_program'] = "program pr;\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\nendprogram\nmodule top(output int o);\n  assign o = 1;\nendmodule\n"
C['p_class'] = "module top(output int o);\n  class C #(int A = 5, int B = 3);\n    localparam int P = A -> B;\n  endclass\n  assign o = 1;\nendmodule\n"
C['p_func_local'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  function automatic int f();\n    localparam int P = A -> B;\n    return P;\n  endfunction\n  assign o = f();\nendmodule\n"
C['p_typedef_rng'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  typedef logic [(A -> B) + 2:0] t;\n  t v;\n  assign v = 0;\n  assign o = v;\nendmodule\n"
C['p_net_rng'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  wire [(A === B) + 3:0] w = 0;\n  assign o = w;\nendmodule\n"
C['p_gen_if'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  if (A -> B) begin : g\n    assign o = 1;\n  end else begin : h\n    assign o = 2;\n  end\nendmodule\n"
C['p_gen_for'] = "module top(output int o[2]);\n  localparam int A = 5, B = 3;\n  for (genvar i = 0; i < (A -> B) + 1; i++) begin : g\n    assign o[i] = i;\n  end\nendmodule\n"
C['p_var_init'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  int v = A -> B;\n  assign o = v;\nendmodule\n"
C['p_enum_val'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  typedef enum int {X = A -> B, Y = 4} e_t;\n  assign o = X;\nendmodule\n"
C['p_case_item'] = "module top(input int i, output int o);\n  localparam int A = 5, B = 3;\n  always_comb case (i)\n    A -> B: o = 1;\n    default: o = 0;\n  endcase\nendmodule\n"
C['p_def_arg'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  function automatic int f(int x = A -> B);\n    return x;\n  endfunction\n  assign o = f();\nendmodule\n"
C['p_iface_param'] = "interface ifc #(parameter int A = 5, B = 3);\n  localparam int P = A === B;\n  logic [P:0] s;\nendinterface\nmodule top(output int o);\n  ifc i();\n  assign o = i.P;\nendmodule\n"
C['p_unread'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  assign o = 1;\nendmodule\n"
C['p_always_read'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  always_comb o = P;\nendmodule\n"
C['p_range_read'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  logic [P+2:0] v;\n  assign v = 0;\n  assign o = v;\nendmodule\n"
C['p_rng_read_ceq'] = "module top(output logic [3:0] o);\n  localparam int A = 5, B = 3;\n  localparam int P = A !== B;\n  logic [P:0] v;\n  assign v = 0;\n  assign o = v;\nendmodule\n"
C['p_names'] = "module top(output int o);\n  localparam int WIDTH = 5, DEPTH = 3;\n  localparam int CFG_EN = WIDTH -> DEPTH;\n  assign o = CFG_EN;\nendmodule\n"
C['p_order'] = "module top(output int o);\n  localparam int B = 3;\n  localparam int P = B -> A;\n  localparam int A = 5;\n  assign o = P;\nendmodule\n"
C['p_sep_decl'] = "module top(output int o);\n  localparam int A = 5;\n  localparam int B = 3;\n  localparam int P = A -> B, Q = 7;\n  assign o = P + Q;\nendmodule\n"
# readers
C['r_chain'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  localparam int Q = P + 1;\n  localparam int R = Q * 2;\n  assign o = R;\nendmodule\n"
C['r_chain_bare'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  localparam int Q = P + 1;\n  localparam int R = Q;\n  assign o = R;\nendmodule\n"
C['r_two'] = "module top(output int o, o2);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  localparam int Q1 = P + 1;\n  localparam int Q2 = P * 2;\n  assign o = Q1;\n  assign o2 = Q2;\nendmodule\n"
C['r_twice'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  localparam int Q = P + P;\n  assign o = Q;\nendmodule\n"
C['r_reader_and_ca'] = "module top(output int o, o2);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  localparam int Q = P + 1;\n  assign o = Q;\n  assign o2 = P;\nendmodule\n"
C['r_child_ovr'] = "module m #(parameter int X = 1) (output int o);\n  localparam int Y = X + 1;\n  assign o = Y;\nendmodule\nmodule top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  m #(.X(P)) u(o);\nendmodule\n"
C['r_gen'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  if (1) begin : g\n    localparam int Q = P + 1;\n    assign o = Q;\n  end\nendmodule\n"
C['r_bits'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  localparam int Q = $bits(P);\n  assign o = Q;\nendmodule\n"
C['r_clog2'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  localparam int Q = $clog2(P + 4);\n  assign o = Q;\nendmodule\n"
C['r_tern'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  localparam int Q = 1 ? 2 : P;\n  assign o = Q;\nendmodule\n"
C['r_untyped'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam P = A -> B;\n  localparam Q = P + 1;\n  assign o = Q;\nendmodule\n"
C['r_body_param_reader'] = "module top(output int o);\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  parameter int Q = P + 1;\n  assign o = Q;\nendmodule\n"
C['r_hdr_reader'] = "module top #(parameter int A = 5, B = 3, P = A -> B, Q = P + 1) (output int o);\n  assign o = Q;\nendmodule\n"
C['r_child_reader_ovr'] = "module m #(parameter int A = 5, B = 3, P = A -> B, Q = P + 1) (output int o);\n  assign o = Q;\nendmodule\nmodule top(output int o, o2);\n  m u1(o);\n  m #(.P(0)) u2(o2);\nendmodule\n"
C['r_iface'] = "interface ifc;\n  localparam int A = 5, B = 3;\n  localparam int P = A -> B;\n  localparam int Q = P + 1;\nendinterface\nmodule top(output int o);\n  ifc i();\n  assign o = i.Q;\nendmodule\n"
for n, t in C.items():
    d = os.path.join(out, n); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(t)
print(len(C))
