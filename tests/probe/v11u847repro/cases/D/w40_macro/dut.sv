`define LEAD ##[1:2] b
module top (input logic a, b, c, clk);
  property q1;
    @(posedge clk) a |-> `LEAD;
  endproperty
  assert property (q1);
endmodule
