package pex;
  let sum2(x, y) = x + y;
endpackage
package qex;
  let mul2(x, y) = x * y;
endpackage
module top(input logic [3:0] a, b, output logic [7:0] o);
  import pex::*;
  import qex::*;
  assign o = mul2(a, b);
endmodule
