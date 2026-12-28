module top (input logic clk, rst, a, b, c, d);
  property q1;
    @(posedge clk) a |-> first_match((b ##1 c) and d);
  endproperty
  assert property (q1);
endmodule
