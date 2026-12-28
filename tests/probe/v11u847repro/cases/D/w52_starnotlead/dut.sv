module top (input logic a, b, c, clk);
  property q1;
    @(posedge clk) a |-> c ##[*] b;
  endproperty
  assert property (q1);
endmodule
