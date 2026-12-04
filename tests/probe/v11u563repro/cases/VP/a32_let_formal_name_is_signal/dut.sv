package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] x, y, output logic [4:0] o1, o2);
  import pex::*;
  assign o1 = sum2(y, x);
  assign o2 = sum2(x, y);
endmodule
