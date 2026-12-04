package pex;
  let sum2(x, y) = x + y;
endpackage
module top(output logic [4:0] o);
  import pex::*;
  localparam int P = sum2(2, 3);
  assign o = P;
endmodule
