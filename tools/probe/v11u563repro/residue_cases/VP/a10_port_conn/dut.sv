package pex;
  let sum2(x, y) = x + y;
endpackage
module m(input logic [4:0] i, output logic [4:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  m u(.i(sum2(a, b)), .o(o));
endmodule
