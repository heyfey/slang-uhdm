`define FM first_match(a ##1 b)
module top (input logic clk, a, b, c);
  property p;
    @(posedge clk) c |-> `FM;
  endproperty
  assert property (p);
endmodule
