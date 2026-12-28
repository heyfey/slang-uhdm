module top (input logic clk, rst, a, b, c, d);
  sequence s1;
    @(posedge clk) first_match(a ##1 b);
  endsequence
  assert property (s1);
endmodule
