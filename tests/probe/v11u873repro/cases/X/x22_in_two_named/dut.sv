module m (input .p(w[3:0]), input .q(w[5:4]));
wire [7:0] w;
endmodule
module top;
  logic [3:0] x;
  logic [1:0] y;
  m u (.p(x), .q(y));
endmodule
