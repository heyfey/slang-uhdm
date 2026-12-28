module top (input logic clk, rst, a, b, c, d);
  property q1;
    @(posedge clk) a |-> if (b) c else d;
  endproperty
  assert property (q1);
endmodule
