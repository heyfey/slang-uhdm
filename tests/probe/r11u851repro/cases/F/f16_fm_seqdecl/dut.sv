module top (input logic clk, rst, a, b, c, d);
  sequence s1;
    first_match(a ##[1:2] b);
  endsequence
  assert property (@(posedge clk) s1);
endmodule
