module m(input logic clk, input logic a);
endmodule
module top;
  logic clk, a;
  m u(.clk, .*);
endmodule
