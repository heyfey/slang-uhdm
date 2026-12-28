module top (input logic clk, a, b, c);
  sequence q;
    first_match(a ##1 b);
  endsequence
  property p;
    @(posedge clk) c |-> q;
  endproperty
  assert property (p);
endmodule
