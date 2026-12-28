module top (input logic clk, a, b, c);
  sequence q(x, y);
    first_match(x ##1 y);
  endsequence
  property p;
    @(posedge clk) c |-> q(a, b);
  endproperty
  assert property (p);
endmodule
