import os, sys
root = sys.argv[1]
LEAF = "module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);\n  assign o = i;\nendmodule\n"
NT = "  typedef struct packed { logic [1:0] a; } n_t;\n  typedef struct packed { n_t a; logic [1:0] b; } s_t;\n"
DUT = lambda td, inst: f"module dut (input logic [3:0] i, output logic [3:0] o);\n{td}{inst}endmodule\n"
P = {}
P['p01_struct_flat'] = LEAF + DUT("  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;\n", "  leaf #(.T(s_t)) u (.i(i), .o(o));\n")
P['p02_vector'] = LEAF + DUT("  typedef logic [3:0] s_t;\n", "  leaf #(.T(s_t)) u (.i(i), .o(o));\n")
MID = "module mid #(parameter type T = logic) (input T i, output logic [3:0] o);\n  leaf #(.T(T)) u (.i(i), .o(o));\nendmodule\n"
P['p03_relay'] = LEAF + MID + DUT(NT, "  mid #(.T(s_t)) m (.i(i), .o(o));\n")
P['p04_norelay'] = LEAF + MID.replace("leaf #(.T(T)) u", "leaf u") + DUT(NT, "  mid #(.T(s_t)) m (.i(i), .o(o));\n")
MID2 = "module mid2 #(parameter type T = logic) (input T i, output logic [3:0] o);\n  leaf #(.T(T)) u (.i(i), .o(o));\nendmodule\n"
P['p05_relay3'] = LEAF + MID2 + MID.replace("leaf #(.T(T)) u", "mid2 #(.T(T)) u") + DUT(NT, "  mid #(.T(s_t)) m (.i(i), .o(o));\n")
HOLD = lambda b: ("module hold #(parameter int W = 2) (input logic [3:0] i, output logic [3:0] o);\n"
    f"  typedef struct packed {{ logic [{b}:0] a; }} n_t;\n  typedef struct packed {{ n_t a; logic [1:0] b; }} s_t;\n"
    "  leaf #(.T(s_t)) u (.i(i), .o(o));\nendmodule\n"
    "module dut (input logic [3:0] i, output logic [3:0] o);\n  hold #(.W(2)) h (.i(i), .o(o));\nendmodule\n")
P['p06_bound_ref'] = LEAF + HOLD("W-1")
P['p07_bound_lit'] = LEAF + HOLD("1")
CA = lambda decl: f"module leaf #(parameter type T = logic) (input logic [7:0] i);\n  {decl} x;\n  assign x = i;\nendmodule\n" + \
    "module dut (input logic [7:0] i);\n" + NT + "  leaf #(.T(s_t)) u (.i(i));\nendmodule\n"
P['p08_ca_arr_of_T'] = CA("T [1:0]")
P['p09_ca_vec'] = CA("logic [7:0]")
for name, src in P.items():
    d = os.path.join(root, 'P', name)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(src)
print(len(P))
