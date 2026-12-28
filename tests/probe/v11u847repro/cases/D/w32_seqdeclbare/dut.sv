module top (input logic a, b, c, clk);
  sequence s1;
    ## [1:2] b;
  endsequence
  property q1;
    @(posedge clk) a |-> s1;
  endproperty
  assert property (q1);
endmodule
