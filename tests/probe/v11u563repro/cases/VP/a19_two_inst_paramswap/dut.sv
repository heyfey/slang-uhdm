package pex;
  let sum2(x, y) = x + y;
endpackage
module m #(parameter int W = 4) (input logic [W-1:0] a, b, output logic [W:0] o);
  import pex::*;
  assign o = sum2(a, b);
endmodule
module top(input logic [7:0] c, d, input logic [3:0] a, b, output logic [8:0] o2, output logic [4:0] o1, o3);
  m #(8) u2(c, d, o2);
  m #(4) u1(a, b, o1);
  m #(4) u3(b, a, o3);
endmodule
