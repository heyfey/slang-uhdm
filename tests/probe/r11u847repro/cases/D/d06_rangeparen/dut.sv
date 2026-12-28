module top (input logic a, b, clk);
  property q1;
    @(posedge clk) a |-> (##[1:5] b);
  endproperty
  assert property (q1);
endmodule
