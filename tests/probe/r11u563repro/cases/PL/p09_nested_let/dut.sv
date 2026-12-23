package pex;
  let sum2(x, y) = x + y;
  let sum3(x, y, z) = sum2(x, y) + z;
endpackage
module top(input logic [3:0] a, b, c, output logic [5:0] o);
  import pex::*;
  assign o = sum3(a, b, c);
endmodule
