package pex;
  let sum2(x, y) = x + y;
endpackage
module m1(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  assign o = sum2(a, b);
endmodule
module top(input logic [3:0] a, b, output logic [4:0] o, p);
  import pex::*;
  m1 u(a, b, o);
  always_comb p = sum2(b, a);
endmodule
