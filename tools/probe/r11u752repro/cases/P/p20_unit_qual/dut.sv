package pk;
  typedef logic [3:0] mubi_t;
endpackage
typedef struct packed {
  logic     v;
  pk::mubi_t m;
} s_t;
module top (input logic clk, input logic [3:0] a, output logic [3:0] o);
  s_t q;
  always_ff @(posedge clk) q <= '{v: 1'b1, m: a};
  assign o = q.m;
endmodule
