module top (input logic clk, a, b, c);
  int x;
  localparam int P = 2;
  sequence q;
    (a ##1 b)[*2];
  endsequence
  assert property (@(posedge clk) c |-> q);
endmodule
