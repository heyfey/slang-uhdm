module top(input logic clk, a, b);
  property p(logic x, logic q);
    x |-> q;
  endproperty
  a1: assert property (@(posedge clk) p(a, b));
endmodule
