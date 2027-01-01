module sub (inout [3:0] ad, input [3:0] d, input en);
  tran sw [3:0] (ad, d);
endmodule
module dut_top (inout [3:0] a1, a2, input [3:0] d, input en);
  sub s1 (a1, d, en);
  sub s2 (a2, d, en);
endmodule
