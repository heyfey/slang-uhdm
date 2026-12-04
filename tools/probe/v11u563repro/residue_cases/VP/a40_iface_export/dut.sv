package pex;
  let sum2(x, y) = x + y;
endpackage
package q;
  import pex::sum2;
  export pex::sum2;
endpackage
interface ifc(input logic [3:0] a, b);
  import q::*;
  logic [4:0] s;
  assign s = sum2(a, b);
endinterface
module top(input logic [3:0] a, b);
  ifc i1(a, b);
endmodule
