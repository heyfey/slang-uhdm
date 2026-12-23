#!/usr/bin/env python3
# E grid: base expression forms of `a_i[EXPR +: 4]` inside a pattern in a gen-for cont_assign
import os, sys
root=sys.argv[1]
H='''package pk; parameter int PP = 2; parameter int unsigned PU = 3; endpackage
module top #(parameter int K = 1, parameter int unsigned KU = 1, parameter logic [7:0] KL = 1,
  parameter integer KI = 1, parameter bit [3:0] KB = 1, parameter KN = 1, parameter int W = 4,
  parameter int KNEG = -1) (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    localparam int L = q*2+1;
    logic [3:0] m [2];
    assign m = '{a_i[%s +: 4], b_i};
    assign o[q] = m;
  end
endmodule
'''
E={
'e01_pow':'q**2','e02_addmul':'(q+1)*4','e03_muladd':'q*4+1','e04_shlor':'(q<<2)|1',
'e05_negadd':'-q+8','e06_submul':'8-q*4','e07_subadd':'q-1+4','e08_ashl':'q<<<2',
'e09_ashr':'q>>>1','e10_eq':'(q==1)*4','e11_land':'(q&&1)*4','e12_lnot':'(!q)*4',
'e13_bnot':'~q & 7','e14_redand':'(&q)*4','e15_sized':"q*4'd4",'e16_hex':"q*'h4",
'e17_bin':"q*4'b100",'e18_ssized':"q*4'sd4",'e19_addsized':"q+4'd1",'e20_Kmuladd':'K*4+q',
'e21_KU':'KU*4+q','e22_KL':'KL+q','e23_KI':'KI+q','e24_KB':'KB+q','e25_KN':'KN+q',
'e26_qK':'q+K','e27_shlbig':'q*(1<<4)','e28_s32':"q*32'd8",'e29_modmul':'(q*4)%3',
'e30_wide':"(q*64'h100000000)>>30",'e31_shl63':'(q<<63)>>61','e32_clog':'$clog2(W)*q',
'e33_bits':'$bits(b_i)*q','e34_qW':'q*W','e35_tern':'(q ? 4 : 8)','e36_negmid':'q*4-8+8',
'e37_unneg':'-(q*4)+8','e38_xor':'q*4^1','e39_cast':'int\'(q)*4','e40_ucast':'unsigned\'(q)*4',
'e41_pkg':'pk::PP*q','e42_pkgU':'pk::PU+q','e43_L':'L+1','e44_Lmul':'L*q',
'e45_neglit':'q*-4+8','e46_KNEG':'KNEG+q+1','e47_qplusq':'q+q','e48_lit_add':'1+q',
'e49_lit_add_lit':'q+1+1','e50_sub_neg':'q-1','e51_div':'(q+2)/2','e52_gt':'(q>0)<<2',
'e53_lor':'(q||0)*4','e54_redor':'(|q)<<2','e55_unplus':'+q*4','e56_KUmul':'KU*q',
'e57_Kadd':'K+q','e58_KLmul':'KL*q','e59_sizedmul':"4'd4*q",'e60_signedcast':"signed'(q)*4",
'e61_sub_sized':"q*4-4'd0",'e62_pkgadd':'pk::PP+q','e63_KshrA':'(K<<3)>>1','e64_neq':'(q!=0)*4',
'e65_qminusK':'q-K+1','e66_paren_left':'(q*4)+1','e67_mul_paren':'q*(2+2)','e68_Wq':'W*q',
}
for k,v in E.items():
    d=os.path.join(root,'E',k); os.makedirs(d,exist_ok=True)
    open(d+'/dut.sv','w').write(H%v)
