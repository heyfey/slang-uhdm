package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, output logic [4:0] o);
  import pex::*;
  assign o = sum2(a, 4'd5);
endmodule
