module top (input logic clk, rst, a, b, c, d);
  property q1;
    @(posedge clk) weak(b ##1 c);
  endproperty
  assert property (q1);
endmodule
