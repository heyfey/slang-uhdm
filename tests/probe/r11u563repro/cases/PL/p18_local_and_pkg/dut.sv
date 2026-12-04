package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b, output logic [4:0] o, output logic [4:0] p);
  import pex::*;
  let dif(x, y) = x - y;
  assign o = sum2(a, b);
  assign p = dif(a, b);
endmodule
