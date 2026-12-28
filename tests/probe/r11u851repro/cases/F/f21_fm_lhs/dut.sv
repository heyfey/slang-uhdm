module top (input logic clk, rst, a, b, c, d);
  property q1;
    @(posedge clk) first_match(a ##[1:2] b) |-> c;
  endproperty
  assert property (q1);
endmodule
