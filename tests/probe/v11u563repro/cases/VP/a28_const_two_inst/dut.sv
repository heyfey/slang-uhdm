package pex;
  let sum2(x, y) = x + y;
endpackage
module m(input logic [3:0] a, output logic [4:0] o);
  import pex::*;
  assign o = sum2(a, 4'd5);
endmodule
module top(input logic [3:0] a, b, output logic [4:0] o1, o2);
  m u1(a, o1);
  m u2(b, o2);
endmodule
