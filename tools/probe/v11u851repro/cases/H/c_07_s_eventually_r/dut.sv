module top (input logic clk, rst, a, b, c, input logic [1:0] e);
  int x;
  sequence s;
    a ##1 b;
  endsequence
  sequence s2(t);
    t ##1 b;
  endsequence
  property q(t);
    t |-> b;
  endproperty
  property p;
    int v;
    @(posedge clk) c |-> s_eventually [1:2] a;
  endproperty
  assert property (p);
endmodule
