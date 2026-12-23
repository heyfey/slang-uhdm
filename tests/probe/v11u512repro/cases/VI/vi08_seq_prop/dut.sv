module top(input logic clk, a, b, c);
  property p; @(posedge clk) (a <-> b) |-> c; endproperty
  assert property (p);
endmodule
