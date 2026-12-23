#!/usr/bin/env python3
# H grid: edge encodings (negative operands, mixed nests, override params) for pattern ips base, bit-select, conn
import os, sys
root=sys.argv[1]
H='''module top #(parameter int K = 1, parameter int KNEG = -1, parameter int KS = 4'd1, parameter int KX = 4'h1,
  parameter int KP = K, parameter int KC2 = $bits(logic [3:0]), parameter int KR = K*2+1)
  (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    logic [3:0] m [2];
    assign m = '{a_i[%s +: 4], b_i};
    assign o[q] = m;
  end
endmodule
'''
E={'h01_qKNEG':'q*KNEG+8','h02_negshl':'((q-1)<<2)+8','h03_negdiv':'(q-2)/2+4','h04_negmod':'(q-3)%%2+4',
'h05_KS':'q+KS','h06_KX':'q+KX','h07_KP':'q+KP','h08_KC2':'q+KC2','h09_KR':'q+KR','h10_unminusK':'-K+q+4',
'h11_paren_unminus':'-(q)+4','h12_shr_mul':'(q*8)>>1','h13_xor_add':'(q^1)+1','h14_and_add':'(q&1)+K',
'h15_sub_add_K':'K-q+1','h16_mul_shift':'q*4<<1','h17_plus_neg':'q+(-1)+2','h18_nested_add':'((q+1)+1)+1',
'h19_add_mul_add':'(q+1)*(q+2)','h20_shl_add':'(q<<1)+(q<<2)'}
for k,v in E.items():
    d=os.path.join(root,'H',k); os.makedirs(d,exist_ok=True)
    open(d+'/dut.sv','w').write(H%v)
C='''module sub(input logic [3:0] x, output logic [3:0] y); assign y = x; endmodule
module mid #(parameter int K = 1) (input logic [127:0] a_i, output logic [3:0] o [2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    sub u(.x(a_i[%s +: 4]), .y(o[q]));
  end
endmodule
module top(input logic [127:0] a_i, output logic [3:0] o [3][2]);
  mid #(.K(4)) m0(.a_i(a_i), .o(o[0]));
  mid #(.K(2*2)) m1(.a_i(a_i), .o(o[1]));
  mid #(.K(4'd4)) m2(.a_i(a_i), .o(o[2]));
endmodule
'''
for k,v in {'k01_Kq':'K+q','k02_qK':'q+K','k03_Kmul':'K*q','k04_Kshl':'(K<<1)+q','k05_bare':'q'}.items():
    d=os.path.join(root,'K',k); os.makedirs(d,exist_ok=True)
    open(d+'/dut.sv','w').write(C%v)
