package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [7:0] a, output logic [4:0] o);
  import pex::*;
  assign o = sum2(a[3:0], a[7:4]);
endmodule
