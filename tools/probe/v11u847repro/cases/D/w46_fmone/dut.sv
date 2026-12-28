module top (input logic a, b, c, clk);
  property q1;
    @(posedge clk) first_match(##1 b);
  endproperty
  assert property (q1);
endmodule
