interface bif #(parameter int W = 4) (input logic [W-1:0] c);
  logic [W-1:0] d;
  modport m(input c, d);
endinterface
module s(bif bus);
endmodule
module top;
  logic [5:0] c6; logic [7:0] c8;
  bif #(.W(6)) M(c6);
  bif #(.W(8)) N(c8);
  s d1(.bus(M));
  s d2(.bus(N));
endmodule
