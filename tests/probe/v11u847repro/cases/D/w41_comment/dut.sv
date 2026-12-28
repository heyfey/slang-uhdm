module top (input logic a, b, c, clk);
  property q1;
    @(posedge clk) a |-> ##/*x*/[1:2] b;
  endproperty
  assert property (q1);
endmodule
