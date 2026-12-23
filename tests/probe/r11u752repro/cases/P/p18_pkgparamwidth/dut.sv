package pk;
  parameter int W = 4;
  typedef logic [W-1:0] mubi_t;
endpackage
module top import pk::*; (input logic clk, input logic [3:0] a, output logic [3:0] o);
  typedef struct packed {
    logic  v;
    mubi_t m;
  } s_t;
  s_t q;
  always_ff @(posedge clk) q <= '{v: 1'b1, m: a};
  assign o = q.m;
endmodule
