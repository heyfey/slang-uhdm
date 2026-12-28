module top (input logic clk, rst, a, b, c, d);
  property q1;
    logic x;
    @(posedge clk) a |-> first_match((b, x = d) ##1 c);
  endproperty
  assert property (q1);
endmodule
