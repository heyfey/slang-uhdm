module m (output .p(r[3:0]), output .q(r[7:4]));
logic [7:0] r;
endmodule
module top;
  logic [3:0] x, y;
  m u (.p(x), .q(y));
endmodule
