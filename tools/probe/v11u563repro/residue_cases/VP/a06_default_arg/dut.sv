package pex;
  let add(x, y = 4'd1) = x + y;
endpackage
module top(input logic [3:0] a, output logic [4:0] o);
  import pex::*;
  assign o = add(a);
endmodule
