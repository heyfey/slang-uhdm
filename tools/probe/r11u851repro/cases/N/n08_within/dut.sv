module top (input logic clk, rst, a, b, c, d);
  property q1;
    @(posedge clk) a |-> (b within (c ##2 d));
  endproperty
  assert property (q1);
endmodule
