module top (input logic clk, a, b, c);
  property p;
    @(posedge clk) if (a) first_match(b ##1 c) else strong(c ##1 b);
  endproperty
  assert property (p);
endmodule
