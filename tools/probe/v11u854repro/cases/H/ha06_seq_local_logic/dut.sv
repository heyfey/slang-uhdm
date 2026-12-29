module top(input logic clk, a, b);
  sequence s(local input logic x, untyped y);
    (y, x = y) ##1 x;
  endsequence
  a1: assert property (@(posedge clk) s(a, b));
endmodule
