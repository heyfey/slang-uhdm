module top (input logic a, b, c, clk);
  property q1;
    @(posedge clk) a |-> ##
      [1:2] b;
  endproperty
  assert property (q1);
endmodule
