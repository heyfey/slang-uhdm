package pex;
  let sum2(x, y) = x + y;
endpackage
interface ifc(input logic [3:0] a, b);
  import pex::*;
  logic [4:0] o;
  assign o = sum2(a, b);
endinterface
module top(input logic [3:0] a, b);
  ifc u(a, b);
endmodule
