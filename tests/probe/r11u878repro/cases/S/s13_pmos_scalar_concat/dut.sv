module top(inout [3:0] ad, input [1:0] d, input en);
  pmos sw (ad, {2'b0, d}, en);
endmodule
