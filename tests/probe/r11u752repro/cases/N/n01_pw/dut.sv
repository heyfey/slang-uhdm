package pk;
  parameter int W = 4;
  typedef logic [W-1:0] mubi_t;
endpackage
module top import pk::*; (input logic clk, input mubi_t a, output mubi_t o);
  mubi_t q;
  always_ff @(posedge clk) q <= a;
  assign o = q;
endmodule
