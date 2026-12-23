package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic clk, input logic [3:0] a, b);
  import pex::*;
  assert property (@(posedge clk) sum2(a, b) != 0);
endmodule
