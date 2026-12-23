module top(input logic clk, input logic a, input logic b);
  localparam int b0 = 1;
  localparam int D = b0 + 1;
  sequence s1; a ##D b; endsequence
  assert property (@(posedge clk) s1);
  assert property (@(posedge clk) a |-> ##1 s1);
  cover property (@(posedge clk) $past(a, D) |-> b);
endmodule
