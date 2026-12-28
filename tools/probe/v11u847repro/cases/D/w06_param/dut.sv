module top (input logic a, b, c, clk);
  localparam int P = 1, Q = 3;
  property q1;
    @(posedge clk) a |-> ##[P:Q] b;
  endproperty
  assert property (q1);
endmodule
