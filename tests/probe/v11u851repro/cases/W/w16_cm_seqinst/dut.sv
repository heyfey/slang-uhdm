module top (input logic clk, a, b, c);
  int x;
  localparam int P = 2;
  sequence s;
    a ##1 b;
  endsequence
  property p;
    int v;
    @(posedge clk) c |-> (s ##1 c, v = x)[*2];
  endproperty
  assert property (p);
endmodule
