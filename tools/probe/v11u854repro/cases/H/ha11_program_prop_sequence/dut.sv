program pg(input logic clk, a, b);
  property p(x, sequence q);
    x |-> q;
  endproperty
  a1: assert property (@(posedge clk) p(a, b));
endprogram

module top(input logic clk, a, b);
  pg u(.clk(clk), .a(a), .b(b));
endmodule
