module m (input logic [1:0] a, int b);
endmodule
module top;
  logic [1:0] x;
  int y;
  m u (x, y);
endmodule
