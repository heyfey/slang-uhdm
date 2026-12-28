module top (input logic clk, a, b, c);
  int x;
  sequence s;
    a ##1 b;
  endsequence
  property p;
    int v;
    @(posedge clk) (a ##1 b, v = x)[*1:2] |-> c;
  endproperty
  assert property (p);
endmodule
