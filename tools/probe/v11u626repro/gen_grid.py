#!/usr/bin/env python3
"""vgrid.py <out>: the held-out verifier grid of pass 626 (v11u626).
U: unbound half (gen-local target), arm form / condition / selected side.
L: where the assignment stands.  B: the bound half (module-body target)."""
import os, sys
out = sys.argv[1]
def put(grid, cell, text):
    d = os.path.join(out, grid, cell); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(text)

U = """module dut #(parameter int K = 100) (input logic a, output logic [31:0] o);
  localparam int L = 100;
  generate if (1) begin : gb
    logic [31:0] q;
    assign q = %s;
    assign o = q;
  end endgenerate
endmodule
"""
u = {
 'u01_f_dec16': "1'b0 ? 32'd0 : 16'd7",
 'u02_f_dec64': "1'b0 ? 8'd1 : 64'd9",
 'u03_cmpcond_hex8': "(2 > 1) ? 8'hA5 : 8'h00",
 'u04_nest_inner_f': "1'b1 ? (1'b0 ? 8'd1 : 8'd2) : 8'd3",
 'u05_nest_in_false': "1'b0 ? 8'd3 : (1'b1 ? 8'd4 : 8'd5)",
 'u06_fill0': "1'b1 ? '0 : 8'd1",
 'u07_fill1': "1'b1 ? '1 : 8'd1",
 'u08_fillx': "1'b1 ? 'x : 8'd1",
 'u09_binx': "1'b1 ? 8'bx1 : 8'd1",
 'u10_string': "1'b1 ? \"ab\" : 16'd0",
 'u11_unsz_hex': "1'b1 ? 'h1F : 8'd0",
 'u12_unsz_dec': "1'b1 ? 'd7 : 8'd0",
 'u13_shex8': "1'b1 ? 8'shFF : 8'd0",
 'u14_add_ovf32': "1'b1 ? (32'hFFFF_FFFF + 32'd1) : 32'd0",
 'u15_add_ovf8': "1'b1 ? (8'd200 + 8'd100) : 32'd0",
 'u16_add_64_33': "1'b1 ? (64'd1 + 33'd1) : 32'd0",
 'u17_add_65_8': "1'b1 ? (65'd1 + 8'd1) : 32'd0",
 'u18_shl_sized': "1'b1 ? (32'd1 << 4'd3) : 32'd0",
 'u19_redand': "1'b1 ? (&8'hFF) : 32'd0",
 'u20_gt_mixed': "1'b1 ? (8'd3 > 32'd2) : 32'd0",
 'u22_concat_mixed': "1'b1 ? {3'd1, 5'd2} : 32'd0",
 'u23_bits_type': "1'b1 ? $bits(logic [12:0]) : 32'd0",
 'u24_clog2_k': "1'b1 ? $clog2(K) : 32'd0",
 'u25_add_k': "1'b1 ? (K + 32'd1) : 32'd0",
 'u26_sub_neg8': "1'b1 ? (8'd5 - 8'd7) : 32'd0",
 'u27_real': "1'b1 ? 1.5 : 32'd0",
 'u28_pow': "1'b1 ? (3'd2 ** 2) : 32'd0",
 'u29_mod': "1'b1 ? (32'd7 % 32'd3) : 32'd0",
 'u30_xor': "1'b1 ? (32'd6 ^ 32'd3) : 32'd0",
 'u31_ne8': "1'b1 ? (8'd1 != 8'd2) : 32'd0",
 'u32_caseeq': "1'b1 ? (8'd1 === 8'd1) : 32'd0",
 'u33_ashr': "1'b1 ? (32'd5 >>> 1) : 32'd0",
 'u34_unsz_cond': "1 ? 8'd5 : 8'd6",
 'u35_lognot8': "1'b1 ? (!8'd0) : 32'd0",
 'u36_logor8': "1'b1 ? (8'd2 || 8'd0) : 32'd0",
 'u37_logand_add4': "1'b1 ? ((8'd1 && 8'd1) + 4'd1) : 32'd0",
 'u38_cast_signed': "1'b1 ? signed'(8'd5) : 32'd0",
 'u39_add_unb_sized': "1'b1 ? (5 + 8'd1) : 32'd0",
 'u40_add_sized_unb': "1'b1 ? (8'd1 + 5) : 32'd0",
 'u41_sub_unb': "1'b1 ? (5 - 1) : 32'd0",
 'u42_add_1bit': "1'b1 ? (1'b1 + 1'b1) : 32'd0",
 'u43_shl_ovf': "1'b1 ? (8'd255 << 1) : 32'd0",
 'u44_lt_unb': "1'b1 ? (3 < 5) : 32'd0",
 'u45_lcond': "L > 5 ? 8'd5 : 8'd6",
 'u46_kcond': "K ? 8'd5 : 8'd6",
 'u47_dec33': "1'b1 ? 33'd5 : 32'd0",
 'u48_hex1': "1'b1 ? 1'h1 : 32'd0",
 'u49_div': "1'b1 ? (32'd7 / 32'd2) : 32'd0",
 'u50_add_hex_unb': "1'b1 ? (8'hF + 1) : 32'd0",
 'u51_concat_unb': "1'b1 ? {8'd1, 8'd2, 16'd3} : 32'd0",
 'u52_neg_hex': "1'b1 ? (-8'h1) : 32'd0",
 'u53_neg_unb': "1'b1 ? (-1) : 32'd0",
 'u54_oct_w': "1'b1 ? 12'o7777 : 32'd0",
 'u55_dec_zero': "1'b1 ? 32'd0 : 32'd1",
}
for c, a in u.items(): put('U', c, U % a)

# narrower / other targets of the unbound half
UT = """module dut(input logic a, output logic [63:0] o);
  generate if (1) begin : gb
    %s q;
    assign q = %s;
    assign o = 64'(q);
  end endgenerate
endmodule
"""
ut = {
 'ut01_w4_hex8': ("logic [3:0]", "1'b1 ? 8'hFF : 4'd0"),
 'ut02_int_dec8': ("int", "1'b1 ? 8'd5 : 8'd0"),
 'ut03_w4_add': ("logic [3:0]", "1'b1 ? (8'd200 + 8'd100) : 4'd0"),
 'ut04_byte_unb': ("byte", "1'b1 ? 300 : 0"),
 'ut05_w1_logand': ("logic", "1'b1 ? (8'd2 && 8'd3) : 1'b0"),
 'ut06_w64_unb': ("logic [63:0]", "1'b1 ? 7 : 0"),
 'ut07_signed8_neg': ("logic signed [7:0]", "1'b1 ? (-8'd3) : 8'd0"),
 'ut08_bit16_concat': ("bit [15:0]", "1'b1 ? {4'h1, 4'h2} : 16'd0"),
}
for c, (t, a) in ut.items(): put('U', c, UT % (t, a))

# L: where the assignment stands (arm literal and arm add)
arms = {'lit': "1'b1 ? 8'd5 : 8'd6", 'add': "1'b1 ? (8'd2 + 8'd3) : 8'd6", 'fls': "1'b0 ? 8'd5 : 8'd6"}
places = {
 'l01_genfor': """module dut(output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : gf
    logic [7:0] q;
    assign q = %s;
  end
  assign o = gf[0].q;
endmodule
""",
 'l02_gencase': """module dut #(parameter int M = 2) (output logic [7:0] o);
  case (M)
    1: begin : c1 logic [7:0] q; assign q = 8'd0; end
    default: begin : cd
      logic [7:0] q;
      assign q = %s;
    end
  endcase
endmodule
""",
 'l03_nest3_anc': """module dut(output logic [7:0] o);
  if (1) begin : a1
    logic [7:0] q;
    if (1) begin : a2
      if (1) begin : a3
        assign q = %s;
      end
    end
  end
endmodule
""",
 'l04_unnamed': """module dut(output logic [7:0] o);
  if (1) begin
    logic [7:0] q;
    assign q = %s;
  end
endmodule
""",
 'l05_iface': """interface ifc;
  if (1) begin : gi
    logic [7:0] q;
    assign q = %s;
  end
endinterface
module dut(output logic [7:0] o);
  ifc u_i();
endmodule
""",
 'l06_child2': """module chld(output logic [7:0] o);
  if (1) begin : gc
    logic [7:0] q;
    assign q = %s;
  end
endmodule
module dut(output logic [7:0] o1, o2);
  chld u1(.o(o1));
  chld u2(.o(o2));
endmodule
""",
 'l07_elemsel': """module dut(output logic [7:0] o);
  if (1) begin : gb
    logic [15:0] q;
    assign q[7:0] = %s;
  end
endmodule
""",
 'l08_concat_lhs': """module dut(output logic [7:0] o);
  if (1) begin : gb
    logic [3:0] q1, q2;
    assign {q1, q2} = %s;
  end
endmodule
""",
 'l09_struct_mem': """module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] f; logic [7:0] g; } s_t;
  if (1) begin : gb
    s_t q;
    assign q.f = %s;
  end
endmodule
""",
 'l10_outport': """module dut(output logic [7:0] o);
  if (1) begin : gb
    assign o = %s;
  end
endmodule
""",
 'l11_gennet_child': """module leaf(input logic [7:0] i);
endmodule
module dut(output logic [7:0] o);
  if (1) begin : gb
    wire [7:0] q;
    assign q = %s;
    leaf u_l(.i(q));
  end
endmodule
""",
 'l12_alwayscomb': """module dut(output logic [7:0] o);
  if (1) begin : gb
    logic [7:0] q;
    always_comb q = %s;
  end
endmodule
""",
 'l13_anc_net': """module dut(output logic [7:0] o);
  if (1) begin : a1
    wire [7:0] q;
    if (1) begin : a2
      assign q = %s;
    end
  end
endmodule
""",
 'l14_unpacked_elem': """module dut(output logic [7:0] o);
  if (1) begin : gb
    logic [7:0] q [2];
    assign q[1] = %s;
  end
endmodule
""",
 'l15_modbody': """module dut(output logic [7:0] o);
  logic [7:0] q;
  assign q = %s;
endmodule
""",
 'l16_netdecl': """module dut(output logic [7:0] o);
  if (1) begin : gb
    wire [7:0] q = %s;
  end
endmodule
""",
 'l17_genfor_var_anc': """module dut(output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : gf
    logic [7:0] q;
    if (1) begin : in
      assign q = %s;
    end
  end
endmodule
""",
 'l18_tri_net': """module dut(output logic [7:0] o);
  if (1) begin : gb
    tri [7:0] q;
    assign q = %s;
  end
endmodule
""",
 'l19_two_assigns': """module dut(output logic [7:0] o);
  if (1) begin : gb
    logic [7:0] q, r;
    assign q = %s;
    assign r = %s;
  end
endmodule
""",
}
for pn, pt in places.items():
    for an, a in arms.items():
        if pn == 'l19_two_assigns':
            put('L', pn + '_' + an, pt % (a, a))
        else:
            put('L', pn + '_' + an, pt % a)

# B: the bound half (module-body target)
B = """package pk;
  parameter bit PB = 1;
endpackage
module dut(input logic a, output logic [63:0] o);
  localparam bit LB = 1;
  %s r;
  generate if (1) begin : gb
    assign r = %s;
  end endgenerate
  assign o = 64'(r);
endmodule
"""
b = {
 'b01_f_dec8': ("logic [31:0]", "1'b0 ? 32'd0 : 8'd5"),
 'b02_nest': ("logic [31:0]", "1'b1 ? (1'b0 ? 8'd1 : 8'd2) : 8'd3"),
 'b03_hex8_w4': ("logic [3:0]", "1'b1 ? 8'hA5 : 4'd0"),
 'b04_oct9_w4': ("logic [3:0]", "1'b1 ? 9'o777 : 4'd0"),
 'b05_unszhex_w8': ("logic [7:0]", "1'b1 ? 'hF : 8'd0"),
 'b06_unszdec_w8': ("logic [7:0]", "1'b1 ? 'd5 : 8'd0"),
 'b07_unszbin_w8': ("logic [7:0]", "1'b1 ? 'b101 : 8'd0"),
 'b08_lcond': ("logic [31:0]", "LB ? 8'd5 : 8'd6"),
 'b10_pkcond': ("logic [31:0]", "pk::PB ? 8'd5 : 8'd6"),
 'b12_unb300_w8': ("logic [7:0]", "1'b1 ? 300 : 8'd0"),
 'b13_unb_int': ("int", "1'b1 ? 5 : 0"),
 'b14_dec8_int': ("int", "1'b1 ? 8'd5 : 8'd0"),
 'b16_bin1_w1': ("logic", "1'b1 ? 1'b1 : 1'b0"),
 'b19_binx': ("logic [7:0]", "1'b1 ? 8'b1x01 : 8'd0"),
 'b20_unb_w64': ("logic [63:0]", "1'b1 ? 9 : 0"),
 'b21_hex64_w32': ("logic [31:0]", "1'b1 ? 64'hFFFF_FFFF_FFFF_FFFF : 32'd0"),
 'b22_dec64_w32': ("logic [31:0]", "1'b1 ? 64'd7 : 32'd0"),
 'b23_hex4_w32': ("logic [31:0]", "1'b1 ? 4'hA : 32'd0"),
 'b24_bin8_w32': ("logic [31:0]", "1'b1 ? 8'b1010_0101 : 32'd0"),
 'b25_oct3_w8': ("logic [7:0]", "1'b1 ? 3'o5 : 8'd0"),
 'b26_cmpcond': ("logic [7:0]", "(3 > 2) ? 8'd5 : 8'd0"),
 'b27_fill1': ("logic [7:0]", "1'b1 ? '1 : 8'd0"),
 'b28_unbcond': ("logic [7:0]", "1 ? 8'd5 : 8'd0"),
 'b29_nest_false': ("logic [7:0]", "1'b0 ? 8'd3 : (1'b1 ? 8'h4 : 8'd5)"),
 'b30_shex': ("logic [7:0]", "1'b1 ? 8'shF0 : 8'd0"),
 'b31_unb0_w8': ("logic [7:0]", "1'b1 ? 0 : 8'd1"),
 'b32_hex8_w8': ("logic [7:0]", "1'b1 ? 8'hA5 : 8'd0"),
 'b33_bit16_hex4': ("bit [15:0]", "1'b1 ? 4'hC : 16'd0"),
 'b34_wire_hex': ("wire [7:0]", "1'b1 ? 4'hC : 8'd0"),
 'b35_signedw8_dec': ("logic signed [7:0]", "1'b1 ? 8'd200 : 8'd0"),
 'b36_unb_negmask': ("logic [3:0]", "1'b1 ? 4294967295 : 4'd0"),
}
for c, (t, a) in b.items(): put('B', c, B % (t, a))

# B places: genvar condition, overridden parameter child twice, port target, element
bp = {
 'bp01_genvar': """module dut(output logic [7:0] o);
  logic [7:0] r [2];
  for (genvar i = 0; i < 2; i++) begin : gf
    assign r[i] = (i == 0) ? 8'd5 : 8'd6;
  end
  assign o = r[0];
endmodule
""",
 'bp02_child_ovr2': """module chld #(parameter bit P = 0) (output logic [7:0] o);
  logic [7:0] r;
  if (1) begin : gc
    assign r = P ? 8'd5 : 8'd6;
  end
  assign o = r;
endmodule
module dut(output logic [7:0] o1, o2);
  chld #(.P(1)) u1(.o(o1));
  chld #(.P(0)) u2(.o(o2));
endmodule
""",
 'bp03_outport': """module dut(output logic [7:0] o);
  if (1) begin : gb
    assign o = 1'b1 ? 4'hC : 8'd0;
  end
endmodule
""",
 'bp04_elem': """module dut(output logic [7:0] o);
  logic [15:0] r;
  if (1) begin : gb
    assign r[7:0] = 1'b1 ? 8'd5 : 8'd0;
  end
  assign o = r[7:0];
endmodule
""",
 'bp05_child_lit2': """module chld(output logic [7:0] o);
  logic [7:0] r;
  if (1) begin : gc
    assign r = 1'b1 ? 8'h5 : 8'd0;
  end
  assign o = r;
endmodule
module dut(output logic [7:0] o1, o2);
  chld u1(.o(o1));
  chld u2(.o(o2));
endmodule
""",
 'bp06_two_same': """module dut(output logic [7:0] o);
  logic [7:0] r, s;
  if (1) begin : gb
    assign r = 1'b1 ? 4'hC : 8'd0;
    assign s = 1'b0 ? 4'hC : 8'o7;
  end
  assign o = r ^ s;
endmodule
""",
 'bp07_nest3': """module dut(output logic [7:0] o);
  logic [7:0] r;
  if (1) begin : a1
    if (1) begin : a2
      if (1) begin : a3
        assign r = 1'b1 ? 8'd5 : 8'd0;
      end
    end
  end
  assign o = r;
endmodule
""",
 'bp08_iface': """interface ifc;
  logic [7:0] r;
  if (1) begin : gi
    assign r = 1'b1 ? 8'hA : 8'd0;
  end
endinterface
module dut(output logic [7:0] o);
  ifc u_i();
  assign o = u_i.r;
endmodule
""",
 'bp09_enumcond': """module dut(output logic [7:0] o);
  typedef enum logic {N0, N1} n_t;
  logic [7:0] r;
  if (1) begin : gb
    assign r = (N1 == N1) ? 8'd5 : 8'd0;
  end
  assign o = r;
endmodule
""",
}
for c, t in bp.items(): put('B', c, t)

# N: non-ternary logical folds elsewhere (law 27 site and module scope)
N = {
 'n01_gen_logand_w8': """module dut(output logic [7:0] o);
  if (1) begin : gb
    logic [7:0] q;
    assign q = 8'd2 && 8'd0;
    assign o = q;
  end
endmodule
""",
 'n02_gen_lognot_w1': """module dut(output logic o);
  if (1) begin : gb
    logic q;
    assign q = !4'd3;
    assign o = q;
  end
endmodule
""",
 'n03_mod_logand': """module dut(output logic [7:0] o);
  assign o = 8'd2 && 8'd3;
endmodule
""",
 'n04_mod_tern_logor': """module dut(output logic [7:0] o);
  assign o = 1'b1 ? (8'd2 || 8'd0) : 8'd1;
endmodule
""",
 'n05_gen_logor_add': """module dut(output logic [31:0] o);
  if (1) begin : gb
    logic [31:0] q;
    assign q = (8'd0 || 8'd0) + 16'd4;
    assign o = q;
  end
endmodule
""",
 'n06_gen_lognot_nested': """module dut(output logic [31:0] o);
  if (1) begin : gb
    logic [31:0] q;
    assign q = !(!8'd3);
    assign o = q;
  end
endmodule
""",
 'n07_gen_bound_logand': """module dut(output logic [7:0] o);
  logic [7:0] r;
  if (1) begin : gb
    assign r = 8'd2 && 8'd3;
  end
  assign o = r;
endmodule
""",
 'n08_param_logand': """module dut(output logic [7:0] o);
  localparam logic [7:0] P = 8'd2 && 8'd3;
  if (1) begin : gb
    logic [7:0] q;
    assign q = P;
    assign o = q;
  end
endmodule
""",
}
for c, t in N.items(): put('N', c, t)

# Q: minimal pairs (declaration place, literal form, Lhs form)
Q = {
 'q01_anc_var_gen': "module dut(output logic [7:0] o);\n  if (1) begin : a1\n    logic [7:0] q;\n    if (1) begin : a2\n      assign q = 1'b1 ? 8'd5 : 8'd6;\n    end\n  end\nendmodule\n",
 'q02_anc_var_mod': "module dut(output logic [7:0] o);\n  logic [7:0] q;\n  if (1) begin : a1\n    if (1) begin : a2\n      assign q = 1'b1 ? 8'd5 : 8'd6;\n    end\n  end\nendmodule\n",
 'q03_anc_net_gen': "module dut(output logic [7:0] o);\n  if (1) begin : a1\n    wire [7:0] q;\n    if (1) begin : a2\n      assign q = 1'b1 ? 8'd5 : 8'd6;\n    end\n  end\nendmodule\n",
 'q04_anc_net_mod': "module dut(output logic [7:0] o);\n  wire [7:0] q;\n  if (1) begin : a1\n    if (1) begin : a2\n      assign q = 1'b1 ? 8'd5 : 8'd6;\n    end\n  end\nendmodule\n",
 'q05_own_net_gen': "module dut(output logic [7:0] o);\n  if (1) begin : a1\n    wire [7:0] q;\n    assign q = 1'b1 ? 8'd5 : 8'd6;\n  end\nendmodule\n",
 'q06_own_net_mod': "module dut(output logic [7:0] o);\n  wire [7:0] q;\n  if (1) begin : a1\n    assign q = 1'b1 ? 8'd5 : 8'd6;\n  end\nendmodule\n",
 'q07_bound_dec8': "module dut(output logic [7:0] o);\n  logic [7:0] r;\n  if (1) begin : gb\n    assign r = 1'b1 ? 8'd5 : 8'd0;\n  end\n  assign o = r;\nendmodule\n",
 'q08_bound_unszdec': "module dut(output logic [7:0] o);\n  logic [7:0] r;\n  if (1) begin : gb\n    assign r = 1'b1 ? 'd5 : 8'd0;\n  end\n  assign o = r;\nendmodule\n",
 'q09_unb_dec16': "module dut(output logic [15:0] o);\n  if (1) begin : gb\n    logic [15:0] q;\n    assign q = 1'b1 ? 16'd5 : 16'd0;\n  end\nendmodule\n",
 'q10_unb_str16': 'module dut(output logic [15:0] o);\n  if (1) begin : gb\n    logic [15:0] q;\n    assign q = 1\'b1 ? "ab" : 16\'d0;\n  end\nendmodule\n',
 'q11_var_whole': "module dut(output logic [15:0] o);\n  if (1) begin : gb\n    logic [15:0] q;\n    assign q = 1'b1 ? 8'd5 : 8'd0;\n  end\nendmodule\n",
 'q12_var_sel': "module dut(output logic [15:0] o);\n  if (1) begin : gb\n    logic [15:0] q;\n    assign q[7:0] = 1'b1 ? 8'd5 : 8'd0;\n  end\nendmodule\n",
}
for c, t in Q.items(): put('Q', c, t)
