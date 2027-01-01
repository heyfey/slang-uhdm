module top #(parameter N = 4) (inout [N-1:0] ad, input [N-1:0] d, input en);
  pmos sw [N-1:0] (ad, d, en);
endmodule
