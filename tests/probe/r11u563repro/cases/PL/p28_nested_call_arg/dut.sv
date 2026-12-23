package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b, c, output logic [5:0] o);
  import pex::*;
  assign o = sum2(sum2(a, b), c);
endmodule
