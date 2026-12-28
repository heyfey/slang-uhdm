module top (input logic clk, a, b, c);
  property p;
    @(posedge clk) a |-> if (b) (if (c) a else b) else c;
  endproperty
  assert property (p);
endmodule
