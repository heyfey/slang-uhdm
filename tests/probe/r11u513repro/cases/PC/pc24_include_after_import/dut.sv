package p;
  parameter int K = 4;
endpackage
import p::*;
`include "cls24.svh"
module top(output int r);
  initial r = C::f(1);
endmodule
