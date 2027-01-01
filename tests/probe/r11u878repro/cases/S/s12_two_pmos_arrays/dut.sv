module top(inout [3:0] ad, inout [3:0] ae, input [3:0] d, input en);
  pmos sw [3:0] (ad, d, en);
  nmos sx [3:0] (ae, d, en);
endmodule
