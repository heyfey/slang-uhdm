module top(inout [7:0] ad, input [7:0] d, input en);
  pmos sw [3:0] (ad[3:0], d[7:4], en);
endmodule
