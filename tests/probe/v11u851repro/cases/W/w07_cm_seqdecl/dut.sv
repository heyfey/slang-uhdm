module top (input logic clk, a, b, c);
  int x;
  localparam int P = 2;
  sequence q;
    int v;
    (a ##1 b, v = x)[*2];
  endsequence
  assert property (@(posedge clk) c |-> q);
endmodule
