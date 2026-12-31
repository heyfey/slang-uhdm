module m (input .p(w[3:0]), input .q());
wire [7:0] w;
endmodule
module top;
  logic [3:0] x;
  m u (.p(x), .q());
endmodule
