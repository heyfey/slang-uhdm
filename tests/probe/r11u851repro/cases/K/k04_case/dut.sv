module top (input logic clk, rst, a, b, c, d);
  property q1;
    @(posedge clk) a |-> case (b) 1'b1: c; default: d; endcase;
  endproperty
  assert property (q1);
endmodule
