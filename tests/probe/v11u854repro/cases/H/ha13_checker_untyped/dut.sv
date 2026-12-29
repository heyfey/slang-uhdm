checker ck(untyped x, event clk);
  a1: assert property (@(clk) x);
endchecker

module top(input logic clk, a, b);
  ck c1(a, posedge clk);
endmodule
