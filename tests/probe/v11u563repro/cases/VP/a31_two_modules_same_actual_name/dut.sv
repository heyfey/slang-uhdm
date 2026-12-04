package pex;
  let sum2(x, y) = x + y;
endpackage
module m1(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  assign o = sum2(a, b);
endmodule
module m2(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  assign o = sum2(b, a);
endmodule
module top(input logic [3:0] a, b, output logic [4:0] o1, o2, o3);
  m1 u1(a, b, o1);
  m2 u2(a, b, o2);
  m1 u3(b, a, o3);
endmodule
