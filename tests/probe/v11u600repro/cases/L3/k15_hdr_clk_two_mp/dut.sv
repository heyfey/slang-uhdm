interface intf (input logic clk);
  logic a, b;
  modport mp (input clk, a, output b);
  modport sl (input clk, b, output a);
endinterface
module m (interface.mp bus);
endmodule
module top;
  logic clk;
  intf i (clk);
  m u (.bus(i));
endmodule
