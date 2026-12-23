interface ifc(input logic [3:0] a, b [1:0]);
endinterface
module top;
  logic [3:0] x, y;
  ifc u(.a(x), .b(y));
endmodule
