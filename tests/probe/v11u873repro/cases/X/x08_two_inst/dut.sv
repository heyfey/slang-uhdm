module m (input .p(w[3:0]));
wire [7:0] w;
endmodule
module top;
  logic [3:0] x, y;
  m u1 (.p(x));
  m u2 (y);
endmodule
