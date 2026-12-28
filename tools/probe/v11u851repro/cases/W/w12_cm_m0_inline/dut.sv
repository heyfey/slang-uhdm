module top (input logic clk, a, b, c);
  int x;
  localparam int P = 2;
  assert property (@(posedge clk) (a ##1 b, x = x) |-> c);
endmodule
