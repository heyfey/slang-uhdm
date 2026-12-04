package pex;
  let sum2(x, y) = x + y;
endpackage
`define A a
module top(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  assign o = sum2(`A, b);
endmodule
