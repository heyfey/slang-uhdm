package pex;
  let mx(s, x, y) = s ? x : y;
endpackage
module top(input logic s, input logic [3:0] a, b, output logic [3:0] o);
  import pex::*;
  assign o = mx(s, a, b);
endmodule
