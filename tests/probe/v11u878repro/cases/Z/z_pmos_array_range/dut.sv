module dut_top (inout [3:0] ad, input [3:0] d, input en);
  pmos sw [3:0] (ad, d, en);
endmodule
