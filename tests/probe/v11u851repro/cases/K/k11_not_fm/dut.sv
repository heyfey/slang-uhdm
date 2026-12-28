module top (input logic clk, a, b, c);
  property p;
    @(posedge clk) not first_match(a ##1 b);
  endproperty
  assert property (p);
endmodule
