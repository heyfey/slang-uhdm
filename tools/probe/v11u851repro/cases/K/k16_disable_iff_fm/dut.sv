module top (input logic clk, rst, a, b, c);
  property p;
    @(posedge clk) disable iff (rst) c |-> first_match(a ##1 b);
  endproperty
  assert property (p);
endmodule
