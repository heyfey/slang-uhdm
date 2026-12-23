import os, sys
root = sys.argv[1]
HOLD = """module dut (input logic [3:0] i);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i));
endmodule
"""
def leaf(body, ports="input logic [3:0] i", params="parameter type T = logic"):
    return f"module leaf #({params}) ({ports});\n{body}endmodule\n"
C = {}
# CA axis
C['c01_ca_var'] = leaf("  T x;\n  assign x = i;\n") + HOLD
C['c02_proc_var'] = leaf("  T x;\n  always_comb x = i;\n") + HOLD
C['c03_ca_member'] = leaf("  T x;\n  assign x.b = i[1:0];\n") + HOLD
C['c04_ca_bitsel'] = leaf("  T x;\n  assign x[0] = i[0];\n") + HOLD
C['c05_ca_bodynet'] = leaf("  wire T x;\n  assign x = i;\n") + HOLD
C['c06_netdecl_assign'] = leaf("  wire T x = i;\n") + HOLD
C['c07_ca_in_genblk'] = leaf("  T x;\n  if (1) begin : g\n    assign x = i;\n  end\n") + HOLD
C['c08_var_in_genblk'] = leaf("  if (1) begin : g\n    T x;\n    assign x = i;\n  end\n") + HOLD
C['c09_ca_concat'] = leaf("  T x;\n  assign {x} = i;\n") + HOLD
C['c10_outvar_port'] = leaf("  assign o = i;\n", ports="input logic [3:0] i, output var T o") + HOLD.replace("(.i(i))", "(.i(i), .o())")
C['c11_two_params'] = leaf("  T x;\n  U y;\n  assign y = i;\n", params="parameter type T = logic, parameter type U = logic") + HOLD.replace(
    "leaf #(.T(s_t))", "typedef struct packed { n_t a; logic [1:0] c; } r_t;\n  leaf #(.T(s_t), .U(r_t))")
C['c12_var_init'] = leaf("  T x = 4'b0;\n") + HOLD
C['c13_flat_ca'] = leaf("  T x;\n  assign x = i;\n") + HOLD.replace("  typedef struct packed { n_t a; logic [1:0] b; } s_t;", "  typedef struct packed { logic [1:0] c; logic [1:0] b; } s_t;")
C['c14_rhs_only'] = leaf("  T x;\n  logic [3:0] y;\n  assign y = x;\n") + HOLD
C['c15_two_ca'] = leaf("  T x;\n  T y;\n  assign x = i;\n  assign y = i;\n") + HOLD
C['c16_names'] = """module Kid #(parameter type PT = bit) (input logic [3:0] din);
  PT holder;
  assign holder = din;
endmodule
module dut (input logic [3:0] i);
  typedef struct packed { logic [1:0] lo; } Inner;
  typedef struct packed { Inner hi; logic [1:0] tail; } Outer;
  Kid #(.PT(Outer)) inst_k (.din(i));
endmodule
"""
C['c17_ca_ternary'] = leaf("  T x;\n  assign x = i[0] ? i : ~i;\n") + HOLD
C['c18_ca_pattern'] = leaf("  T x;\n  assign x = '{default: '0};\n") + HOLD
C['c19_ca_func_body_local'] = leaf("  function automatic logic [3:0] f(input logic [3:0] a);\n    T v;\n    v = a;\n    return v;\n  endfunction\n  logic [3:0] y;\n  assign y = f(i);\n") + HOLD
# deep-copy axis (no T-typed CA target)
D = {}
D['d01_port_only'] = leaf("  assign o = i;\n", ports="input T i, output logic [3:0] o") + HOLD.replace("input logic [3:0] i)", "input logic [3:0] i, output logic [3:0] o)").replace("(.i(i))", "(.i(i), .o(o))")
HOLDO = HOLD.replace("input logic [3:0] i)", "input logic [3:0] i, output logic [3:0] o)").replace("(.i(i))", "(.i(i), .o(o))")
LO = lambda body: leaf(body, ports="input T i, output logic [3:0] o")
D['d02_union_nested'] = LO("  assign o = i;\n") + HOLDO.replace("typedef struct packed { n_t a; logic [1:0] b; } s_t;", "typedef union packed { n_t a; logic [1:0] b; } s_t;").replace("logic [3:0] i, output", "logic [1:0] i, output").replace("logic [3:0] o)", "logic [1:0] o)")
D['d03_three_level'] = LO("  assign o = i;\n") + HOLDO.replace("  typedef struct packed { n_t a; logic [1:0] b; } s_t;",
    "  typedef struct packed { logic m; } k_t;\n  typedef struct packed { k_t z; logic y; } m_t;\n  typedef struct packed { m_t a; logic [1:0] b; } s_t;")
D['d04_packedarr_override'] = leaf("  assign o = i;\n", ports="input T i, output logic [7:0] o") + HOLDO.replace("leaf #(.T(s_t))", "leaf #(.T(s_t [1:0]))").replace("logic [3:0] i, output logic [3:0] o", "logic [7:0] i, output logic [7:0] o")
D['d05_typedef_of_typedef'] = LO("  assign o = i;\n") + HOLDO.replace("leaf #(.T(s_t))", "typedef s_t s2_t;\n  leaf #(.T(s2_t))")
D['d06_unpacked_struct'] = leaf("  assign o = i.b;\n", ports="input T i, output logic [1:0] o") + """module dut (input logic [1:0] i, output logic [1:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct { n_t a; logic [1:0] b; } s_t;
  s_t v;
  assign v.a = i;
  assign v.b = i;
  leaf #(.T(s_t)) u (.i(v), .o(o));
endmodule
"""
D['d07_two_inst_diff'] = LO("  assign o = i;\n") + HOLDO.replace("  leaf #(.T(s_t)) u (.i(i), .o(o));",
    "  typedef struct packed { logic [1:0] b; n_t a; } r_t;\n  logic [3:0] o2;\n  leaf #(.T(s_t)) u (.i(i), .o(o));\n  leaf #(.T(r_t)) w (.i(i), .o(o2));")
D['d08_two_inst_same'] = LO("  assign o = i;\n") + HOLDO.replace("  leaf #(.T(s_t)) u (.i(i), .o(o));",
    "  logic [3:0] o2;\n  leaf #(.T(s_t)) u (.i(i), .o(o));\n  leaf #(.T(s_t)) w (.i(i), .o(o2));")
D['d09_func_arg'] = leaf("  function automatic logic [3:0] f(input T v);\n    return v;\n  endfunction\n  assign o = f(i);\n", ports="input logic [3:0] i, output logic [3:0] o") + HOLDO
D['d10_func_ret'] = leaf("  function automatic T f(input logic [3:0] v);\n    return v;\n  endfunction\n  assign o = f(i);\n", ports="input logic [3:0] i, output logic [3:0] o") + HOLDO
D['d11_bits'] = leaf("  localparam int W = $bits(T);\n  assign o = W[3:0];\n", ports="input logic [3:0] i, output logic [3:0] o") + HOLDO
D['d12_cast'] = leaf("  assign o = T'(i);\n", ports="input logic [3:0] i, output logic [3:0] o") + HOLDO
D['d13_localparam_type'] = leaf("  localparam type L = T;\n  L v;\n  always_comb v = i;\n  assign o = v;\n", ports="input logic [3:0] i, output logic [3:0] o") + HOLDO
D['d14_body_var_proc'] = leaf("  T v;\n  always_comb v = i;\n  assign o = v;\n", ports="input logic [3:0] i, output logic [3:0] o") + HOLDO
D['d15_child_in_genblk'] = LO("  assign o = i;\n") + HOLDO.replace("  leaf #(.T(s_t)) u (.i(i), .o(o));", "  if (1) begin : g\n    leaf #(.T(s_t)) u (.i(i), .o(o));\n  end")
D['d16_pkg_inner'] = "package pk;\n  typedef struct packed { logic [1:0] a; } n_t;\nendpackage\n" + LO("  assign o = i;\n") + HOLDO.replace("  typedef struct packed { logic [1:0] a; } n_t;\n", "").replace("{ n_t a;", "{ pk::n_t a;")
D['d17_unit_inner'] = "typedef struct packed { logic [1:0] a; } n_t;\n" + LO("  assign o = i;\n") + HOLDO.replace("  typedef struct packed { logic [1:0] a; } n_t;\n", "")
D['d18_iface_tp'] = """interface ifc #(parameter type T = logic) ();
  T x;
endinterface
module dut (input logic [3:0] i);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  ifc #(.T(s_t)) u ();
  assign u.x = i;
endmodule
"""
D['d18b_iface_tp_flat'] = D['d18_iface_tp'].replace("{ n_t a; logic [1:0] b; }", "{ logic [1:0] c; logic [1:0] b; }")
D['d19_program_tp'] = """program prg #(parameter type T = logic) (input T i);
endprogram
module dut (input logic [3:0] i);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  prg #(.T(s_t)) u (.i(i));
endmodule
"""
D['d20_relay_rename'] = LO("  assign o = i;\n") + """module mid #(parameter type U = logic) (input U i, output logic [3:0] o);
  leaf #(.T(U)) v (.i(i), .o(o));
endmodule
""" + HOLDO.replace("leaf #(.T(s_t)) u", "mid #(.U(s_t)) u")
D['d21_signed'] = LO("  assign o = i;\n") + HOLDO.replace("struct packed { n_t a;", "struct packed signed { n_t a;")
D['d22_same_member_twice'] = leaf("  assign o = i[3:0];\n", ports="input T i, output logic [3:0] o") + HOLDO.replace("{ n_t a; logic [1:0] b; }", "{ n_t a; n_t b; }")
D['d23_vec_and_struct'] = LO("  assign o = i;\n") + HOLDO.replace("  typedef struct packed { n_t a; logic [1:0] b; } s_t;", "  typedef logic [1:0] w_t;\n  typedef struct packed { n_t a; w_t b; } s_t;")
D['d24_holder_param'] = LO("  assign o = i;\n") + """module hold #(parameter int W = 1) (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [W:0] a; } n_t;
  typedef struct packed { n_t a; logic [W:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  hold #(.W(1)) h (.i(i), .o(o));
endmodule
"""
D['d25_member_int'] = LO("  assign o = i;\n") + HOLDO.replace("{ n_t a; logic [1:0] b; }", "{ n_t a; bit [1:0] b; }")
D['d26_two_holders'] = LO("  assign o = i;\n") + """module hold #(parameter int W = 1) (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [W:0] a; } n_t;
  typedef struct packed { n_t a; logic [W:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o, output logic [3:0] p);
  hold #(.W(1)) h (.i(i), .o(o));
  hold #(.W(1)) k (.i(i), .o(p));
endmodule
"""
D['d27_cast_holder_also'] = LO("  assign o = i;\n") + HOLDO.replace("  leaf #(.T(s_t)) u (.i(i), .o(o));", "  s_t q;\n  assign q = s_t'('{a: '{a: i[3:2]}, b: i[1:0]});\n  leaf #(.T(s_t)) u (.i(q), .o(o));")
D['d28_struct_param_holder'] = LO("  assign o = i;\n") + HOLDO.replace("  leaf #(.T(s_t))", "  localparam s_t P = '{a: '{a: 2'b01}, b: 2'b10};\n  leaf #(.T(s_t))")
for name, src in list(C.items()) + list(D.items()):
    grp = 'C' if name.startswith('c') else 'D'
    d = os.path.join(root, grp, name)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(src)
print(len(C) + len(D))
