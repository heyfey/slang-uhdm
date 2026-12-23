#!/usr/bin/env python3
import os, sys, re
root=sys.argv[1]
src=open(os.path.join(os.path.dirname(__file__),'mkE.py')).read()
E=eval(re.search(r"^E=(\{.*?\n\})",src,re.S|re.M).group(1))
F=eval(re.search(r"^E=(\{.*?\})",open(os.path.join(os.path.dirname(__file__),'mkF.py')).read(),re.S|re.M).group(1))
HDR='''package pk; parameter int PP = 2; parameter int unsigned PU = 3; endpackage
module sub(input logic [3:0] x, output logic [3:0] y); assign y = x; endmodule
module top #(parameter int K = 1, parameter int unsigned KU = 1, parameter logic [7:0] KL = 1,
  parameter integer KI = 1, parameter bit [3:0] KB = 1, parameter KN = 1, parameter int W = 4,
  parameter int KNEG = -1) (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    localparam int L = q*2+1;
%s
  end
endmodule
'''
G='''    logic m [2];
    assign m = '{a_i[%s], b_i[0]};
    assign o[q][0] = {3'b0, m[0]};'''
C='''    sub u(.x(a_i[%s +: 4]), .y(o[q][0]));'''
for k,v in E.items():
    if k in ('e50_sub_neg',): continue
    for gname,t in (('G',G),('C',C)):
        d=os.path.join(root,gname,k); os.makedirs(d,exist_ok=True)
        open(d+'/dut.sv','w').write(HDR%(t%v))
