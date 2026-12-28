module top (input logic clk, rst, a, b, c, d);
  property q1;
    @(posedge clk) strong(b ##1 c) and (a |-> d);
  endproperty
  assert property (q1);
endmodule
