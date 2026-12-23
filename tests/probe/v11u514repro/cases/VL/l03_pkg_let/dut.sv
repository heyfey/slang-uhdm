package p;
  let f(x, y) = x | y;
endpackage
module top(input logic a, b, output logic o);
  import p::*;
  assign o = f(a, b);
endmodule
