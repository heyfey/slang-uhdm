#!/usr/bin/env python3
"""Pass 626 grid generator: writes one dut.sv per cell under <out>/<grid>/<cell>/.
usage: gen_grid.py <out dir>
Grid T: the gen-scope cont_assign `assign lv = 1'b1 ? <arm> : 32'd0;` on an
own-scope gen-local variable (the unbound half, § genCaUnboundTernFold23), one
arm form per cell.  Grid W: the same arm `32'd2 + 32'd3` / `8'd5` across the
left side's type and width.  Grid P: where the assignment stands.  Grid N: the
non-ternary fold (§ caNonTernFoldEnc27) one operator per cell."""
import os, sys

out = sys.argv[1]

def put(grid, cell, text):
    d = os.path.join(out, grid, cell)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(text)

T = """module dut #(parameter int K = 9) (input logic a, input logic [31:0] b, output logic [31:0] o);
  localparam logic [7:0] PS = 8'd5;
  typedef enum logic [3:0] {E0, E1, E2} e_t;
  generate if (1) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? %s : 32'd0;
    assign o = lv;
  end endgenerate
endmodule
"""
arms = {
    't01_dec32': "32'd5", 't02_dec8': "8'd5", 't03_unbased': "5",
    't04_hex32': "32'h5", 't05_bin4': "4'b1010", 't06_hex64': "64'hFFFF_FFFF_FFFF_FFFF",
    't07_hex72': "72'hFF_FFFF_FFFF_FFFF_FFFF", 't08_sdec32': "32'sd5", 't09_oct8': "8'o17",
    't10_neg32': "(-32'd1)", 't11_neg8': "(-8'd1)",
    't12_add_dec': "(32'd2 + 32'd3)", 't13_add_hex': "(32'h2 + 32'h3)",
    't14_add_mixw': "(8'd2 + 32'd3)", 't15_add_unb': "(2 + 3)", 't16_add_hexdec': "(16'hF + 8'd1)",
    't17_sub': "(32'd2 - 32'd3)", 't18_mul': "(32'd2 * 32'd3)", 't19_shl': "(32'd1 << 3)",
    't20_shr': "(32'd8 >> 1)", 't21_logand': "(32'd2 && 32'd3)", 't22_logor': "(32'd0 || 32'd0)",
    't23_lognot': "(!32'd0)", 't24_bitneg32': "(~32'd0)", 't25_bitneg8': "(~8'd0)",
    't26_bitand': "(32'd6 & 32'd3)", 't27_eq': "(32'd2 == 32'd2)", 't28_lt': "(32'd2 < 32'd3)",
    't29_concat16': "{16'd1, 16'd2}", 't30_concat8': "{8'd1, 8'd2}", 't31_concat_one': "{32'd5}",
    't32_concat_ps': "{PS, PS}", 't33_concat_k': "{K, K}", 't34_concat_cast': "{16'd0, 16'(5)}",
    't35_repl': "{4{8'h0f}}", 't36_clog2': "$clog2(33)", 't37_bits': "$bits(b)",
    't38_inside_t': "(32'd3 inside {32'd1, 32'd3})", 't39_inside_f': "(32'd4 inside {32'd1, 32'd3})",
    't40_param_k': "K", 't41_param_ps': "PS", 't42_enum': "E1", 't43_cast16': "16'(5)",
    't44_nested_tern': "(1'b1 ? 32'd7 : 32'd8)", 't45_add_logand': "(32'd1 + (32'd2 && 32'd3))",
    't46_add_concat': "(32'd1 + {16'd0, 16'd5})", 't47_add_neg': "(32'd1 + (-8'd1))",
    't48_bin1': "1'b1", 't49_xbin': "32'bx", 't50_paren_lit': "(32'd5)",
}
for c, a in arms.items():
    put('T', c, T % a)

# Grid W: the left side's type.
W = """module dut(input logic a, output logic [63:0] o);
  generate if (1) begin : g
    %s lv;
    assign lv = 1'b1 ? %s : 32'd0;
    assign o = lv;
  end endgenerate
endmodule
"""
lhs = {'w1': 'logic', 'w8': 'logic [7:0]', 'w32': 'logic [31:0]', 'w33': 'logic [32:0]',
       'w64': 'logic [63:0]', 'int': 'int', 'byte': 'byte', 'bit16': 'bit [15:0]',
       'st': 'struct packed { logic [7:0] x; logic [7:0] y; }'}
for ln, lt in lhs.items():
    put('W', f'{ln}_lit', W % (lt, "8'd5"))
    put('W', f'{ln}_add', W % (lt, "(32'd2 + 32'd3)"))
    put('W', f'{ln}_logand', W % (lt, "(32'd2 && 32'd3)"))
put('W', 'enum_lit', """module dut(input logic a, output logic [63:0] o);
  typedef enum logic [3:0] {E0, E1, E2} e_t;
  generate if (1) begin : g
    e_t lv;
    assign lv = 1'b1 ? E1 : E0;
    assign o = lv;
  end endgenerate
endmodule
""")

# Grid P: where the assignment stands.
P = {
 'p01_genfor': """module dut(output logic [63:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? %s : 32'd0;
  end
  assign o = {g[0].lv, g[1].lv};
endmodule
""",
 'p02_nested': """module dut(output logic [31:0] o);
  if (1) begin : g
    if (1) begin : h
      logic [31:0] lv;
      assign lv = 1'b1 ? %s : 32'd0;
    end
  end
  assign o = g.h.lv;
endmodule
""",
 'p03_child_once': """module sub(output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? %s : 32'd0;
  end
  assign o = g.lv;
endmodule
module dut(output logic [31:0] o);
  sub u(.o(o));
endmodule
""",
 'p04_child_twice': """module sub(output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? %s : 32'd0;
  end
  assign o = g.lv;
endmodule
module dut(output logic [31:0] o, output logic [31:0] o2);
  sub u(.o(o));
  sub v(.o(o2));
endmodule
""",
 'p05_iface': """interface ifc;
  if (1) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? %s : 32'd0;
  end
endinterface
module dut(output logic [31:0] o);
  ifc i();
  assign o = i.g.lv;
endmodule
""",
 'p06_module_body': """module dut(output logic [31:0] o);
  logic [31:0] lv;
  assign lv = 1'b1 ? %s : 32'd0;
  assign o = lv;
endmodule
""",
 'p07_bound_modvar': """module dut(output logic [31:0] o);
  logic [31:0] lv;
  if (1) begin : g
    assign lv = 1'b1 ? %s : 32'd0;
  end
  assign o = lv;
endmodule
""",
 'p08_gen_net': """module dut(output logic [31:0] o);
  if (1) begin : g
    wire [31:0] lv;
    assign lv = 1'b1 ? %s : 32'd0;
  end
  assign o = g.lv;
endmodule
""",
 'p09_decl_assign': """module dut(output logic [31:0] o);
  if (1) begin : g
    wire [31:0] lv = 1'b1 ? %s : 32'd0;
  end
  assign o = g.lv;
endmodule
""",
 'p10_gencase': """module dut #(parameter int S = 1) (output logic [31:0] o);
  case (S)
    1: begin : g
      logic [31:0] lv;
      assign lv = 1'b1 ? %s : 32'd0;
    end
  endcase
  assign o = g.lv;
endmodule
""",
}
P['p11_ancestor_var'] = """module dut(output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    if (1) begin : h
      assign lv = 1'b1 ? %s : 32'd0;
    end
  end
  assign o = g.lv;
endmodule
"""
P['p12_net_fill_untaken'] = """module dut(output logic [31:0] o);
  if (1) begin : g
    wire [31:0] lv;
    assign lv = 1'b1 ? %s : '0;
  end
  assign o = g.lv;
endmodule
"""
P['p13_var_fill_untaken'] = """module dut(output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? %s : '0;
  end
  assign o = g.lv;
endmodule
"""
P['p14_net_namesake'] = """module dut(output logic [31:0] o);
  wire [3:0] lv;
  if (1) begin : g
    wire [31:0] lv;
    assign lv = 1'b1 ? %s : 32'd0;
  end
  assign o = g.lv;
endmodule
"""
P['p15_net_signal_cond'] = """module dut(input logic a, output logic [31:0] o);
  if (1) begin : g
    wire [31:0] lv;
    assign lv = a ? %s : 32'd0;
  end
  assign o = g.lv;
endmodule
"""
for pn, pt in P.items():
    put('P', f'{pn}_lit', pt % "8'd5")
    put('P', f'{pn}_add', pt % "(32'd2 + 32'd3)")

# Grid N: no ternary (§ caNonTernFoldEnc27).
N = """module dut(input logic a, output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    assign lv = %s;
    assign o = lv;
  end
endmodule
"""
nops = {'n01_logand': "32'd2 && 32'd3", 'n02_logor': "32'd2 || 32'd0", 'n03_lognot': "!32'd0",
        'n04_add': "32'd2 + 32'd3", 'n05_add_logand': "32'd1 + (32'd2 && 32'd3)",
        'n06_neg': "-32'd1", 'n07_bitneg8': "~8'd0", 'n08_concat': "{16'd1, 16'd2}",
        'n09_logand_unb': "2 && 3", 'n10_add_lognot': "8'd1 + !32'd0", 'n11_sub': "32'd2 - 32'd3",
        'n12_eq': "32'd2 == 32'd2"}
for c, a in nops.items():
    put('N', c, N % a)

# Grid V: the BOUND half (§ genCaTernaryFoldGenScope22): a module-body target
# assigned from a generate scope, one arm and one target width per cell.
V = """module dut(output logic [63:0] o);
  %s lv;
  if (1) begin : g
    assign lv = 1'b1 ? %s : %s;
  end
  assign o = 64'(lv);
endmodule
"""
vt = {'w1': 'logic', 'w4': 'logic [3:0]', 'w8': 'logic [7:0]', 'w32': 'logic [31:0]',
      'w64': 'logic [63:0]', 'int': 'int', 'bit8': 'bit [7:0]'}
va = {'dec32': "32'd5", 'dec8': "8'd5", 'hex4': "4'hA", 'hex8': "8'hFF", 'bin1': "1'b1",
      'oct6': "6'o17", 'unb': "5", 'sdec8': "8'sd5", 'add': "(8'd2 + 8'd3)"}
for tn, tt in vt.items():
    for an, a in va.items():
        put('V', f'{tn}_{an}', V % (tt, a, "'0"))
put('V', 'w32_nested', V % ('logic [31:0]', "(1'b0 ? 8'd1 : 8'd7)", "'0"))
put('V', 'w32_untaken_lit', (V % ('logic [31:0]', "'1", "8'd7")).replace("1'b1 ?", "1'b0 ?"))
put('V', 'w32_sized_other', V % ('logic [31:0]', "8'd5", "32'd9"))
put('V', 'w32_two_inst', """module sub(output logic [31:0] o);
  logic [31:0] lv;
  if (1) begin : g
    assign lv = 1'b1 ? 8'd5 : '0;
  end
  assign o = lv;
endmodule
module dut(output logic [31:0] o, output logic [31:0] o2);
  sub u(.o(o));
  sub v(.o(o2));
endmodule
""")
put('V', 'w32_genfor', """module dut(output logic [31:0] o);
  logic [31:0] lv;
  for (genvar i = 0; i < 1; i++) begin : g
    assign lv = (i == 0) ? 8'd5 : '0;
  end
  assign o = lv;
endmodule
""")
put('V', 'w32_port', """module dut(output logic [31:0] o);
  if (1) begin : g
    assign o = 1'b1 ? 8'd5 : '0;
  end
endmodule
""")
put('V', 'w32_net', """module dut(output logic [31:0] o);
  wire [31:0] lv;
  if (1) begin : g
    assign lv = 1'b1 ? 8'd5 : '0;
  end
  assign o = lv;
endmodule
""")

# The minimal pairs the clause table names.
for tn in ('w4', 'w32'):
    put('V', f'{tn}_hex5', V % (vt[tn], "8'h5", "'0"))
    put('V', f'{tn}_bin8', V % (vt[tn], "8'b00000101", "'0"))
put('V', 'w72_unb', V % ('logic [71:0]', "5", "'0"))
put('V', 'w72_dec8', V % ('logic [71:0]', "8'd5", "'0"))
put('P', 'p16_net_modbody_lit', """module dut(output logic [31:0] o);
  wire [31:0] lv;
  if (1) begin : g
    assign lv = 1'b1 ? 8'd5 : 32'd0;
  end
  assign o = lv;
endmodule
""")
put('P', 'p17_implicit_net_lit', """module dut(output logic [31:0] o);
  if (1) begin : g
    assign lv = 1'b1 ? 8'd5 : 32'd0;
  end
  assign o = g.lv;
endmodule
""")
put('N', 'n13_bitand', N % "32'd2 & 32'd3")
put('N', 'n14_neg0', N % "-32'd0")
put('V', 'w32_dec8_pcond', """module dut #(parameter int P = 1) (output logic [63:0] o);
  logic [31:0] lv;
  if (1) begin : g
    assign lv = (P != 0) ? 8'd5 : '0;
  end
  assign o = 64'(lv);
endmodule
""")
put('V', 'w32_dec8_lcond', """module dut #(parameter int P = 1) (output logic [63:0] o);
  logic [31:0] lv;
  if (1) begin : g
    assign lv = (1 != 0) ? 8'd5 : '0;
  end
  assign o = 64'(lv);
endmodule
""")
