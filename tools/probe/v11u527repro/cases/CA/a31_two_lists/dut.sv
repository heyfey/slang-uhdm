module m1(input logic [3:0] a [1:0], b);
endmodule
module m2(output logic [3:0] c, d [2:0], input e);
endmodule
module top;
  logic [3:0] x [1:0];
  logic [3:0] y [1:0];
  logic [3:0] c, d;
  logic e;
  m1 u1(.a(x), .b(y));
  m2 u2(.c(c), .d(d), .e(e));
endmodule
