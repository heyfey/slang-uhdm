module top (input logic clk, rst, a, b, c, d);
  property q1;
    @(posedge clk) a |-> first_match(##1 b);
  endproperty
  assert property (q1);
endmodule
