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
    @(posedge clk) c |-> sync_accept_on (rst) a ##1 b;
  endproperty
  assert property (p);
endmodule
