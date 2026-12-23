package pex;
  let dbl(x) = x + x;
endpackage
module top(input logic [3:0] a, output logic [4:0] o);
  import pex::*;
  assign o = dbl(a);
endmodule
