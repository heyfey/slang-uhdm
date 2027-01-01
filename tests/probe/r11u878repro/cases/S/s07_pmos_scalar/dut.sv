module top(inout [3:0] ad, input [3:0] d, input en);
  pmos sw (ad, d, en);
endmodule
