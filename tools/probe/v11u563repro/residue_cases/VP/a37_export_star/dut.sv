package pex;
  let sum2(x, y) = x + y;
endpackage
package q;
  import pex::*;
  export *::*;
  localparam int Z = $bits(sum2(1, 2));
endpackage
module top(input logic [3:0] a, b, output logic [4:0] o);
  import q::*;
  assign o = sum2(a, b);
endmodule
