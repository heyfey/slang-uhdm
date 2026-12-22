import os, sys
root = sys.argv[1]
F = """  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
"""
def mod(decl, act, hdr="", pre="", post=""):
    return f"""{pre}module m{hdr}(output logic [31:0] o);
{F}{decl}  assign o = f({act});
endmodule
{post}"""
cells = {}
D = [("a01_lp_untyped", "  localparam Q = 6;\n"),
     ("a02_lp_int", "  localparam int Q = 6;\n"),
     ("a03_lp_integer", "  localparam integer Q = 6;\n"),
     ("a04_lp_bit64", "  localparam bit [63:0] Q = 6;\n"),
     ("a05_lp_logic8", "  localparam logic [7:0] Q = 6;\n"),
     ("a06_lp_signed8", "  localparam logic signed [7:0] Q = 6;\n"),
     ("a07_lp_typedef", "  typedef bit [63:0] w_t;\n  localparam w_t Q = 6;\n"),
     ("a08_lp_int_tick_d", "  localparam int Q = 'd6;\n"),
     ("a09_lp_int_32d", "  localparam int Q = 32'd6;\n"),
     ("a10_lp_int_4b", "  localparam int Q = 4'b0110;\n"),
     ("a11_lp_int_tick_h", "  localparam int Q = 'h6;\n"),
     ("a12_lp_int_neg", "  localparam int Q = -6;\n"),
     ("a13_lp_int_paren", "  localparam int Q = (6);\n"),
     ("a14_lp_int_add", "  localparam int Q = 3 + 3;\n"),
     ("a15_lp_int_clog2", "  localparam int Q = $clog2(64);\n"),
     ("a16_lp_int_from_lp", "  localparam int Q0 = 6;\n  localparam int Q = Q0;\n"),
     ("a18_param_int_body", "  parameter int Q = 6;\n"),
     ("a22_lp_logic2_trunc", "  localparam logic [1:0] Q = 6;\n"),
     ("a23_lp_real", "  localparam real Q = 6;\n"),
     ("a27_lp_int_underscore", "  localparam int Q = 1_0;\n"),
     ("a26_lp_untyped_64d", "  localparam Q = 64'd6;\n"),
     ("a31_lp_int_big", "  localparam int Q = 2147483647;\n"),
     ("a32_lp_logic8_ovf", "  localparam logic [7:0] Q = 258;\n"),
     ]
for n, d in D:
    cells[n] = mod(d, "Q")
cells["a17_lp_from_pkg"] = mod("  localparam int Q = pk::PP;\n", "Q", pre="package pk;\n  parameter int PP = 6;\nendpackage\n")
cells["a19_port_param_noovr"] = mod("", "Q", hdr=" #(parameter int Q = 6)", post="module top(output logic [31:0] t);\n  m u(.o(t));\nendmodule\n")
cells["a20_port_param_same_ovr"] = mod("", "Q", hdr=" #(parameter int Q = 6)", post="module top(output logic [31:0] t);\n  m #(.Q(6)) u(.o(t));\nendmodule\n")
cells["a21_port_param_parent"] = mod("", "Q", hdr=" #(parameter int Q = 6)", post="module top(output logic [31:0] t);\n  localparam int T = 6;\n  m #(.Q(T)) u(.o(t));\nendmodule\n")
cells["a24_port_param_untyped_noovr"] = mod("", "Q", hdr=" #(parameter Q = 6)", post="module top(output logic [31:0] t);\n  m u(.o(t));\nendmodule\n")
cells["a25_port_lp"] = mod("", "Q", hdr=" #(localparam int Q = 6)")
cells["a28_gen_for_inst"] = mod("  localparam int Q = 6;\n", "Q", post="module top(output logic [31:0] t [3]);\n  for (genvar i = 0; i < 3; i++) begin : g\n    m u(.o(t[i]));\n  end\nendmodule\n")
cells["a29_gen_if_site"] = f"""module m(output logic [31:0] o);
{F}  localparam int Q = 6;
  if (1) begin : g
    assign o = f(Q);
  end
endmodule
"""
cells["a30_gen_lp_site"] = f"""module m(output logic [31:0] o);
{F}  if (1) begin : g
    localparam int Q = 6;
    assign o = f(Q);
  end
endmodule
"""
cells["a33_port_param_inst_in_genfor"] = mod("", "Q", hdr=" #(parameter int Q = 6)", post="module top(output logic [31:0] t [3]);\n  for (genvar i = 0; i < 3; i++) begin : g\n    m u(.o(t[i]));\n  end\nendmodule\n")
cells["a34_two_inst_noovr"] = mod("", "Q", hdr=" #(parameter int Q = 6)", post="module top(output logic [31:0] t, s);\n  m u(.o(t));\n  m v(.o(s));\nendmodule\n")
cells["a35_lp_dec_two_assigns"] = f"""module m(output logic [31:0] o, p);
{F}  localparam int Q = 6;
  localparam int R = 'd6;
  assign o = f(Q);
  assign p = f(R);
endmodule
"""
# actual forms
A = [("b01_x_lit", "64'hx6"), ("b02_z_lit", "64'hz"), ("b03_real_lit", "6.0"),
     ("b04_string_lit", "\"ab\""), ("b05_concat", "{32'h0, 32'h6}"), ("b06_cast", "64'(6)"),
     ("b07_ternary", "1 ? 6 : 2"), ("b09_neg_lit", "-6"), ("b10_cmp_lits", "6 == 6"),
     ("b11_bitnot", "~64'h0"), ("b14_signed_lit", "8'sd6"), ("b15_unbased_unsized", "'1"),
     ("b16_bits", "$bits(o)"), ("b17_paren_lit", "(6)"), ("b18_lit_mul", "2 * 3"),
     ("b19_lit_shift", "1 << 2"), ("b20_lit_unsized_hex", "'h6")]
for n, a in A:
    cells[n] = mod("", a)
F2 = """  function automatic int f2(bit [63:0] a, bit [63:0] b);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); nn += b[0]; return nn;
  endfunction
"""
cells["b08_second_actual_net"] = f"""module m(input logic [63:0] w, output logic [31:0] o);
{F2}  assign o = f2(6, w);
endmodule
"""
cells["b12_two_lits"] = f"""module m(input logic [63:0] w, output logic [31:0] o);
{F2}  assign o = f2(6, 1);
endmodule
"""
cells["b13_second_actual_lp_sized"] = f"""module m(input logic [63:0] w, output logic [31:0] o);
{F2}  localparam int R = 'd1;
  assign o = f2(6, R);
endmodule
"""
cells["b21_interface_site"] = f"""interface ifc(output logic [31:0] o);
{F}  localparam int Q = 6;
  assign o = f(Q);
endinterface
module top(output logic [31:0] t);
  ifc i(.o(t));
endmodule
"""
cells["b22_program_free_net"] = f"""module m(output logic [31:0] o);
{F}  localparam int Q = 6;
  wire [31:0] w;
  assign w = f(Q);
  assign o = w;
endmodule
"""
for n, s in cells.items():
    os.makedirs(f"{root}/{n}", exist_ok=True)
    open(f"{root}/{n}/dut.sv", "w").write(s)
print(len(cells))
