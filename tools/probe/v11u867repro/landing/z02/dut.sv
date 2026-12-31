module top (input clk, input a, input b);
  real r;
  property p1;
    @(posedge clk) (r > 1.5) |-> b;
  endproperty
  property p2;
    @(posedge clk) a |-> (r < -2.25e1) or (r == 1_0.0_5);
  endproperty
  assert property (p1);
  assert property (p2);
endmodule
