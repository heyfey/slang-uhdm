package pk;
  parameter int W = 4;
  typedef logic [W-1:0] mubi_t;
endpackage
module top (input logic clk, input pk::mubi_t a, output pk::mubi_t o);
  pk::mubi_t q;
  always_ff @(posedge clk) q <= a;
  assign o = q;
endmodule
