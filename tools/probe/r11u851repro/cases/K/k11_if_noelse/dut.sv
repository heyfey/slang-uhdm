module top (input logic clk, rst, a, b, c, d);
  property q1;
    @(posedge clk) if (b) c;
  endproperty
  assert property (q1);
endmodule
