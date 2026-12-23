interface ifc(input clk, logic [3:0] d, e);
endinterface
module top;
  logic c;
  logic [3:0] x, y;
  ifc u(c, x, y);
endmodule
