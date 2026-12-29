checker ck(logic x, y, event clk);
  a1: assert property (@(clk) x |-> y);
endchecker

module top(input logic clk, a, b);
  ck c1(a, b, posedge clk);
endmodule
