module top(input logic clk, input logic a, input logic b);
  localparam int W = 2;
  localparam int N = W + 1;
  sequence s1; a ##1 b; endsequence
  property pr; @(posedge clk) a |-> s1; endproperty
  assert property (pr);
  assert property (@(posedge clk) a |=> $past(b, N));
  wire w;
  assign w = a;
  assign w = b;
endmodule
