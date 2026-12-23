package pex;
  let sum2(logic [3:0] x, logic [3:0] y) = x + y;
endpackage
module top(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  assign o = sum2(a, b);
endmodule
