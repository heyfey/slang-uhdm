module top (input logic clk, a, b, c);
  int x;
  sequence s;
    a ##1 b;
  endsequence
  property p;
    int v;
    @(posedge clk) c |-> (first_match(a ##1 b), v = x, v = v + 1)[*2];
  endproperty
  assert property (p);
endmodule
