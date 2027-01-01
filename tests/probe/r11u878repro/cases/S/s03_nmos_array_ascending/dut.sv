module top(inout [3:0] ad, input [3:0] d, input en);
  nmos sw [0:3] (ad, d, en);
endmodule
