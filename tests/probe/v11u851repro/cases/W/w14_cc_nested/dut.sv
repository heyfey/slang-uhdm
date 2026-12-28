module top (input logic clk, a, b, c);
  int x;
  localparam int P = 2;
  property p;
    @(posedge clk) c |-> ((a ##1 b)[*2] ##1 c)[*2];
  endproperty
  assert property (p);
endmodule
