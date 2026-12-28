module top (input logic clk, a, b, c);
  int x;
  property p1;
    int v;
    @(posedge clk) (a, v = x)[*1:3] ##1 b |-> c;
  endproperty
  property p2;
    int v;
    @(posedge clk) (a ##1 b, v = x)[+] |-> c;
  endproperty
  property p3;
    @(posedge clk) (a ##1 b)[*2] |-> c;
  endproperty
  property p4;
    @(posedge clk) a |-> (b ##1 c)[*1:2];
  endproperty
  property p5;
    @(posedge clk) a |-> b[->2] ##1 c[=1];
  endproperty
  assert property (p1);
  assert property (p2);
  assert property (p3);
  assert property (p4);
  assert property (p5);
endmodule
