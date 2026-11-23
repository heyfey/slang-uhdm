interface ifc(input logic clk);
  logic d;
endinterface
module top;
  logic c1, c2;
  ifc i1 (c1), i2 (c2);
endmodule
