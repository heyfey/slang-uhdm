module top (input logic clk, a, b, c);
  property p;
    @(posedge clk) c |-> (first_match(a ##1 b))[*2];
  endproperty
  assert property (p);
endmodule
