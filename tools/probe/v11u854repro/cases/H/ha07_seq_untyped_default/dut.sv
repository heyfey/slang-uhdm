module top(input logic clk, a, b);
  sequence s(logic x, untyped y = 1'b1);
    x ##1 y;
  endsequence
  a1: assert property (@(posedge clk) s(a));
endmodule
