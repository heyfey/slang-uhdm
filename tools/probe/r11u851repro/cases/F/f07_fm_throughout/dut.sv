module top (input logic clk, rst, a, b, c, d);
  property q1;
    @(posedge clk) a |-> first_match(c throughout (b ##1 d));
  endproperty
  assert property (q1);
endmodule
