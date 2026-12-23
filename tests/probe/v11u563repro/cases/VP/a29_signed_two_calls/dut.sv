package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b, output logic [4:0] o1, o2);
  import pex::*;
  assign o1 = sum2($signed(a), b);
  assign o2 = sum2(b, $signed(a));
endmodule
