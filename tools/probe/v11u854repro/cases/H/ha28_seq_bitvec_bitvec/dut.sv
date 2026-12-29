module top(input logic clk, a, b);
  sequence s(bit [1:0] x, bit [1:0] y);
    x[0] ##1 y[1];
  endsequence
  a1: assert property (@(posedge clk) s({a, b}, {b, a}));
endmodule
