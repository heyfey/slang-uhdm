module top (input logic clk, rst, a, b, c, d);
  property q1;
    a |-> first_match(##1 b);
  endproperty
  assert property (@(posedge clk) q1);
endmodule
