module top(input logic clk, a, b);
  sequence s0(x);
    x ##1 x;
  endsequence
  property p(sequence q, property r, untyped u);
    q |-> r and u;
  endproperty
  a1: assert property (@(posedge clk) p(s0(a), b, a));
endmodule
