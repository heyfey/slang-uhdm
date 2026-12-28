module top (input logic a, b, c, clk);
  property q1;
    @(posedge clk) a |-> ##[*] b ##1 c;
  endproperty
  assert property (q1);
endmodule
