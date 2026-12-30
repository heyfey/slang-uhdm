interface intf(input logic clk, input logic a);
endinterface
module top;
  logic clk, a;
  intf i(.clk, .*);
endmodule
