package pex;
  let sum2(x, y) = x + y;
endpackage
interface ifc(input logic [3:0] a, b);
  import pex::*;
  logic [4:0] s;
  assign s = sum2(a, b);
endinterface
module top(input logic [3:0] a, b, c);
  ifc i1(a, b);
  ifc i2(b, c);
endmodule
