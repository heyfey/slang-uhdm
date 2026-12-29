module top(input logic clk, a, b);
  sequence s(untyped x, logic y);
    x ##1 y;
  endsequence
  a1: assert property (@(posedge clk) s(a, b));
endmodule
