module top(input logic clk, a, b);
  assert property (@(posedge clk) a <-> b);
endmodule
