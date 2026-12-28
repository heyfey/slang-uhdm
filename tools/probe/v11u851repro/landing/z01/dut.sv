module top (input logic clk, rst, a, b, c, d);
  sequence s1;
    first_match(a ##[1:3] b);
  endsequence
  property p1;
    @(posedge clk) disable iff (rst) a |-> first_match(b ##[1:2] c) ##1 d;
  endproperty
  property p2;
    @(posedge clk) s1 |=> strong(b ##1 c);
  endproperty
  property p3;
    @(posedge clk) a |-> weak(b ##1 c);
  endproperty
  property p4;
    @(posedge clk) if (a) b |-> c else d;
  endproperty
  ap1: assert property (p1);
  ap2: assume property (p2);
  ap3: cover property (p3);
  ap4: assert property (p4);
  ap5: assert property (@(posedge clk) first_match(a ##1 b) |-> c);
endmodule
