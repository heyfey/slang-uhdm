package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b, output logic [5:0] o);
  import pex::*;
  assign o = sum2(a, b) + sum2(a, b);
endmodule
