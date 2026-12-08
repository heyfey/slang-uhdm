#!/usr/bin/env python3
# F grid: parameter leaves under `+` (the only operator whose encoding reads its operands)
import os, sys
root=sys.argv[1]
H='''module top #(parameter int K = 1, parameter int KM = 2*1, parameter int KA = 1+1, parameter int KS = 3-1,
  parameter int KH = 'h1, parameter int KD = 4'd1, parameter logic [7:0] KL = 1, parameter bit [3:0] KB = 1,
  parameter int KC = $clog2(4), parameter KU = 1, parameter int unsigned KUU = 1)
  (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  localparam int LK = K + 1;
  localparam int LM = K * 2;
  for (genvar q = 0; q < 2; q++) begin : gq
    localparam int L = q*2+1;
    localparam int LA = q+1;
    localparam int LL = 3;
    logic [3:0] m [2];
    assign m = '{a_i[%s +: 4], b_i};
    assign o[q] = m;
  end
endmodule
'''
E={'f01_K':'q+K','f02_KM':'q+KM','f03_KA':'q+KA','f04_KS':'q+KS','f05_KH':'q+KH','f06_KD':'q+KD',
'f07_KLKB':'KL+KB','f08_KC':'q+KC','f09_KU':'q+KU','f10_KUU':'q+KUU','f11_LK':'q+LK','f12_LM':'q+LM',
'f13_L':'q+L','f14_LA':'q+LA','f15_LL':'q+LL','f16_hexlit':"q+'h1",'f17_Lmul':'L*2','f18_negK':'-K+q+2',
'f19_KLKBm':'KL*KB','f20_KminusL':'(L-q)+1','f21_KK':'K+K','f22_LKq':'LK+q+1','f23_K_KL':'K+KL',
'f24_KL_q':'KL+q','f25_KB_KB':'KB+KB','f26_KUU_KUU':'KUU+KUU','f27_KS_K':'KS+K'}
for k,v in E.items():
    d=os.path.join(root,'F',k); os.makedirs(d,exist_ok=True)
    open(d+'/dut.sv','w').write(H%v)
