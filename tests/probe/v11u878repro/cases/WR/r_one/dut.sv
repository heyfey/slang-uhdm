module dut_top #(parameter P = 4) (inout [3:0] ad, input [3:0] d, input en);
  pmos sw [0:0] (ad[0], d[0], en);
endmodule
