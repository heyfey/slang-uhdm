module top (input logic clk, rst, a, b, c, d);
  sequence s;
    b ##1 c;
  endsequence
  property q1;
    @(posedge clk) a |-> first_match(s);
  endproperty
  assert property (q1);
endmodule
