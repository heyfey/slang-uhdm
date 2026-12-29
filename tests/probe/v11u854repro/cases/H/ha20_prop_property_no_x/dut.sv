module top(input logic clk, a, b);
  property p(property q);
    q;
  endproperty
  a1: assert property (@(posedge clk) p(b));
endmodule
