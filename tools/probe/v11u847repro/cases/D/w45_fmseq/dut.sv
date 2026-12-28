module top (input logic a, b, c, clk);
  property q1;
    @(posedge clk) a |-> first_match(a ##1 b);
  endproperty
  assert property (q1);
endmodule
