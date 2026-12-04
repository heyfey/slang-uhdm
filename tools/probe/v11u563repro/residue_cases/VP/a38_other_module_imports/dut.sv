package pex;
  let sum2(x, y) = x + y;
endpackage
package q;
  import pex::sum2;
  export pex::sum2;
endpackage
module m1(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  assign o = sum2(a, b);
endmodule
module top(input logic [3:0] a, b, output logic [4:0] o, o2);
  import q::*;
  assign o = sum2(a, b);
  m1 u(a, b, o2);
endmodule
