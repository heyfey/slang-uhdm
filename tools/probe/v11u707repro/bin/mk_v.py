import os, sys
out = sys.argv[1]
HDR = """module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam bit [2:0] V = 3'b101;
localparam logic [3:0] N = 4'b1000;
localparam logic signed [3:0] SN = -4'sd8;
localparam int I = -1;
localparam int SI = -5;
localparam logic [71:0] W = 72'h1_0000_0000_0000_0001;
localparam logic [71:0] W2 = 72'h10_0000_0000_0000_0000;
localparam bit signed [0:0] SB = 1'sb1;
"""
cells = {
 'v01_x_and_one': "1'bx && B",
 'v02_x_and_zero': "1'bx && A",
 'v03_z_or_one': "1'bz || B",
 'v04_x_or_zero': "1'bx || A",
 'v05_redxor_x': "^4'b1x01",
 'v06_x_eq': "1'bx == 1'b1",
 'v07_not_vec': "!N",
 'v08_vec_and_vec': "N && V",
 'v09_not_int_neg': "!I",
 'v10_int_and': "I && 1'b1",
 'v11_redor_vec': "|N",
 'v11b_redand_vec': "&N",
 'v12_uns_lt_signed_lit': "N < 4'sd3",
 'v13_signed_lt_signed': "SN < 4'sd3",
 'v14_neg_lt_bit': "-1 < 1'b1",
 'v15_int_lt_zero': "I < 0",
 'v16_seq_sext': "3'sb111 == 4'sb1111",
 'v17_seq_mixed': "3'sb111 == 4'b1111",
 'v18_eq_zext': "3'b111 == 4'b0111",
 'v19_wide_eq_true': "W == 72'h1_0000_0000_0000_0001",
 'v20_wide_eq_false': "W == 72'h0_0000_0000_0000_0001",
 'v21_wide_redor': "|W2",
 'v22_wide_not': "!W2",
 'v23_wide_gt': "W2 > 72'h1",
 'v24_nested3': "!(A || (B && !(V == 3'b101)))",
 'v27_neg_lt_zero': "-1 < 0",
 'v28_int_gt_uns32': "I > 32'hFFFF_FFFE",
 'v29_sn_ge_zero': "SN >= 0",
 'v30_sn_ge_bit0': "SN >= 1'b0",
 'v31_rednand': "~&N",
 'v31b_redxnor': "~^V",
 'v32_not_x': "!1'bx",
 'v33_neq_x': "4'b1010 != 4'b1x10",
 'v35_bit_lt_int': "B < 2",
 'v36_cmp_of_ops': "(A || B) == (B && B)",
 'v37_vec_gt_int': "V > 3",
 'v38_sint_lt_neg': "SI < -4",
 'v39_sb_lt_ubit': "SB < 1'b1",
 'v39b_sb_lt_sbit': "SB < 1'sb0",
 'v40_int_eq_ffff': "I == 32'hFFFFFFFF",
 'v41_sn_eq_uns': "SN == 4'b1000",
 'v42_sn_eq_neg': "SN == -8",
 'v43_sn_eq_8': "SN == 8",
 'v44_n_eq_neg8': "N == -8",
 'v45_wide_neq': "W != 72'h1",
 'v46_wide_redand': "&W",
 'v47_int_ne_zero_x': "I != 32'bx",
 'v48_neg_int_lt_uns': "SI < 1'b1",
}
for n, e in cells.items():
    d = os.path.join(out, n); os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(HDR + "localparam s_t P = '{ E: 1'b1, M: {" + e + ", 1'b1, 1'b0, 1'b1, 1'b1} };\nendmodule\n")
