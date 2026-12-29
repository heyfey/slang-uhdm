module top(input logic clk, a, b);
  property p(x, bit q);
    x |-> q;
  endproperty
  a1: assert property (@(posedge clk) p(a, b));
endmodule
