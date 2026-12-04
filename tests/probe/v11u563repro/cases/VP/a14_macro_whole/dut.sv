package pex;
  let sum2(x, y) = x + y;
endpackage
`define S(p, q) sum2(p, q)
module top(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  assign o = `S(a, b);
endmodule
