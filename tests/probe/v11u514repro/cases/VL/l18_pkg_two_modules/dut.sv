package p;
  let f(x, y) = x ^ y;
endpackage
module m(input logic a, b, output logic o);
  import p::*;
  assign o = f(a, b);
endmodule
module top(input logic a, b, output logic o, q);
  m u(a, b, o);
  import p::*;
  assign q = f(b, a);
endmodule
