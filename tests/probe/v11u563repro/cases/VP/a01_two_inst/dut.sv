package pex;
  let sum2(x, y) = x + y;
endpackage
module m(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  assign o = sum2(a, b);
endmodule
module top(input logic [3:0] a, b, c, d, output logic [4:0] o1, o2);
  m u1(a, b, o1);
  m u2(c, d, o2);
endmodule
