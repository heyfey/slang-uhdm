module top(input logic clk, a, b);
  if (1) begin : g
    property p(x, property q);
      x |-> q;
    endproperty
    a1: assert property (@(posedge clk) p(a, b));
  end
endmodule
