#!/usr/bin/env python3
"""Writes grid OV: an untyped parameter overridden by an actual of each producer.
usage: mkgrid_ov.py <out dir>   (cases <out>/<name>/dut.sv)"""
import os, sys
out = sys.argv[1]
# (name, default, actual)
cells = [
  ("v01_lit",            "32",      "13"),
  ("v02_clog2",          "32",      "$clog2(8192)"),
  ("v03_unsigned",       "32",      "$unsigned(13)"),
  ("v04_signed",         "32",      "$signed(13)"),
  ("v05_bits_port",      "32",      "$bits(a)"),
  ("v06_countones",      "32",      "$countones(13)"),
  ("v07_clog2_based",    "32",      "$clog2(32'h2000)"),
  ("v08_unsigned_based", "32",      "$unsigned(4'd13)"),
  ("v09_based_lit",      "32",      "4'd13"),
  ("v10_add_based",      "32",      "4'd10 + 3"),
  ("v11_clog2_def1",     "1'b1",    "$clog2(8192)"),
  ("v12_clog2_def8",     "8'hff",   "$clog2(8192)"),
  ("v13_clog2_def64",    "64'h1",   "$clog2(8192)"),
  ("v14_clog2_defexpr",  "16*2",    "$clog2(8192)"),
  ("v15_clog2_defdec",   "8'd5",    "$clog2(8192)"),
  ("v16_lit_def1",       "1'b1",    "13"),
  ("v17_clog2_param",    "32",      "$clog2(N)"),
  ("v18_clog2_def33",    "33'h1",   "$clog2(8192)"),
  ("v19_clog2_def31",    "31'h1",   "$clog2(8192)"),
  ("v20_clog2_def63",    "63'h1",   "$clog2(8192)"),
  ("v21_clog2_def65",    "65'h1",   "$clog2(8192)"),
  ("v22_signed_neg",     "32",      "$signed(-3)"),
  ("v23_clog2_add",      "32",      "$clog2(8192) + 1"),
  ("v24_bits_type",      "32",      "$bits(logic [12:0])"),
  ("v25_high",           "32",      "$high(a)"),
  ("v26_size",           "32",      "$size(a)"),
  ("v27_clog2_defsigned","4'sd3",   "$clog2(8192)"),
  ("v28_clog2_wide_val", "4'h1",    "$clog2(1 << 40)"),
  ("v29_lit_def65",      "65'h1",   "13"),
  ("v30_signed_def8",    "8'hff",   "$signed(13)"),
  ("v31_signed_def1",    "1'b1",    "$signed(13)"),
  ("v32_signed_defexpr", "16*2",    "$signed(13)"),
  ("v33_unsb_def8",      "8'hff",   "$unsigned(4'd13)"),
  ("v34_unsb_defexpr",   "16*2",    "$unsigned(4'd13)"),
  ("v35_unsigned_def1",  "1'b1",    "$unsigned(13)"),
  ("v36_unsigned_add",   "32",      "$unsigned(10 + 3)"),
  ("v37_bits_def1",      "1'b1",    "$bits(a)"),
  ("v38_low",            "32",      "$low(a)"),
  ("v39_left",           "32",      "$left(a)"),
  ("v40_right",          "32",      "$right(a)"),
  ("v41_clog2_nested",   "32",      "$clog2($bits(a))"),
  ("v42_unsigned_clog2", "32",      "$unsigned($clog2(8192))"),
  ("v43_clog2_neg_def",  "-1",      "$clog2(8192)"),
  ("v44_clog2_def0",     "0",       "$clog2(1)"),
  ("v45_signed_based",   "32",      "$signed(4'd13)"),
  ("v46_unsigned_neg",   "32",      "$unsigned(-3)"),
  ("v47_clog2_signedpar","32",      "$clog2(SN)"),
  ("v48_clog2_paren",    "32",      "($clog2(8192))"),
  ("v49_lit_def64",      "64'h1",   "13"),
  ("v50_unsigned_par",   "32",      "$unsigned(N)"),
  ("v51_signed_par",     "32",      "$signed(N)"),
  ("v52_clog2_typed_int","@int P = 32",          "$clog2(8192)"),
  ("v53_clog2_typed_vec","@logic [7:0] P = 32",  "$clog2(8192)"),
  ("v54_clog2_ranged",   "@[7:0] P = 32",        "$clog2(8192)"),
  ("v55_clog2_ordered",  "#32",     "$clog2(8192)"),
  ("v56_clog2_defparam", "!32",     "$clog2(8192)"),
  ("v57_lit_ordered",    "#32",     "13"),
  ("v58_unsigned_lit_def64", "64'h1", "$unsigned(13)"),
  ("v59_increment",      "32",      "$increment(a)"),
  ("v60_signed_add_defexpr", "16*2", "$signed(10 + 3)"),
  ("v61_signed_clog2",   "32",      "$signed($clog2(8192))"),
  ("v62_signed_def65",   "65'h1",   "$signed(13)"),
  ("v63_signed_clog2_defexpr", "16*2", "$signed($clog2(8192))"),
  ("v64_lit_def128",     "128'h1",  "13"),
  ("v65_clog2_def100",   "100'h1",  "$clog2(8192)"),
  ("v66_signed_add",     "32",      "$signed(10 + 3)"),
  ("v67_clog2_defdec_us","'d5",     "$clog2(8192)"),
  ("v68_unsigned_add_defexpr", "16*2", "$unsigned(10 + 3)"),
  ("v69_bits_defexpr",   "16*2",    "$bits(a)"),
  ("v70_clog2_based_arg_def8", "8'hff", "$clog2(64'h1_0000_0000)"),
  ("v71_unsigned_neg_def8", "8'hff", "$unsigned(-3)"),
]
for n, d, a in cells:
    os.makedirs(os.path.join(out, n), exist_ok=True)
    decl = f"P = {d}"            # untyped parameter with a default
    inst = f"#(.P({a}))"         # named override
    if d.startswith("@"):        # a typed or ranged parameter
        decl = d[1:]
    elif d.startswith("#"):      # ordered override
        decl = f"P = {d[1:]}"; inst = f"#({a})"
    elif d.startswith("!"):      # defparam
        decl = f"P = {d[1:]}"; inst = ""
    sn = "  localparam logic signed [15:0] SN = 16'sd8192;\n" if "SN" in a else ""
    dp = f"  defparam u.P = {a};\n" if d.startswith("!") else ""
    with open(os.path.join(out, n, "dut.sv"), "w") as f:
        f.write(f"""module child #(parameter {decl}) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (input logic [12:0] a, output logic [7:0] o);
  localparam int N = 8192;
{sn}  child {inst} u (.o(o));
{dp}endmodule
""")
