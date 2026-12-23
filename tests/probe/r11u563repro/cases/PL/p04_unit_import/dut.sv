package pex;
  let sum2(x, y) = x + y;
endpackage
import pex::*;
module top(input logic [3:0] a, b, output logic [4:0] o);
  assign o = sum2(a, b);
endmodule
