module top (input logic clk, a, b, c);
  int x;
  sequence s;
    a ##1 b;
  endsequence
  property p;
    int v;
    @(posedge clk) c |-> ($rose(a), v = x);
  endproperty
  assert property (p);
endmodule
