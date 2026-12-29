package pk;
  property p(x, property q);
    x |-> q;
  endproperty
endpackage

module top(input logic clk, a, b);
  import pk::*;
  a1: assert property (@(posedge clk) p(a, b));
endmodule
