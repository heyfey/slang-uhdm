module top (input logic clk, a, b, c);
  property p;
    @(posedge clk) first_match(a ##1 b) |-> strong(b ##1 c);
  endproperty
  assert property (p);
endmodule
