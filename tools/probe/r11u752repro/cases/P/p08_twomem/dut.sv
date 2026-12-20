package pk;
  typedef logic [3:0] mubi_t;
endpackage
module top import pk::*; (input logic clk, input mubi_t a, output mubi_t o);
  typedef struct packed {
    logic  v;
    mubi_t m;
    mubi_t n;
  } s_t;
  s_t q;
  always_ff @(posedge clk) q <= '{v: 1'b1, m: a, n: a};
  assign o = q.m ^ q.n;
endmodule
