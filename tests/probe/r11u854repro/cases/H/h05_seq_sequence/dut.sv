module top(input logic clk, a, b);
  sequence s(x, sequence y);
    x ##1 y;
  endsequence
  c1: cover property (@(posedge clk) s(a, b));
endmodule
