module top (input logic clk, a, b, c);
  int x;
  sequence s;
    a ##1 b;
  endsequence
  property p;
    int v;
    @(posedge clk) c |-> (a throughout (b ##1 c), v = x);
  endproperty
  assert property (p);
endmodule
