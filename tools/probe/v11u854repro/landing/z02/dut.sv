module top(input logic clk, input logic a, input logic b, input logic c);
  sequence s0;
    a ##1 b;
  endsequence
  property p0;
    a |-> c;
  endproperty
  sequence s1(sequence x, untyped y, logic z);
    @(posedge clk) x ##1 y ##1 z;
  endsequence
  property p1(property q, sequence r, untyped u, int n);
    @(posedge clk) r |-> (q and u);
  endproperty
  assert property (p1(p0, s0, b, 3));
  cover sequence (s1(s0, a, c));
endmodule
