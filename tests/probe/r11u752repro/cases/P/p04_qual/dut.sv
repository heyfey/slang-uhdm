package pk;
  typedef logic [3:0] mubi_t;
endpackage
module top (input logic clk, input pk::mubi_t a, output pk::mubi_t o);
  typedef struct packed {
    logic  v;
    pk::mubi_t m;
  } s_t;
  s_t q;
  always_ff @(posedge clk) q <= '{v: 1'b1, m: a};
  assign o = q.m;
endmodule
