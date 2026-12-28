module top (input logic clk, a, b, c);
  int x;
  localparam int P = 2;
  property p;
    int v;
    @(posedge clk) c |-> (a ##1 b, v = x, v = v + 1, v = v + 2)[*2];
  endproperty
  assert property (p);
endmodule
