module top (input logic clk, a, b, c);
  int x;
  sequence s;
    a ##1 b;
  endsequence
  property p;
    int v;
    @(posedge clk) c |-> (a intersect b, v = x, v = v + 1)[*2];
  endproperty
  assert property (p);
endmodule
