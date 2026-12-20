package pk;
  typedef logic [3:0] mubi_t;
endpackage
module sub import pk::*; (input logic clk, input mubi_t a, output mubi_t o);
  typedef struct packed {
    logic  v;
    mubi_t m;
  } s_t;
  s_t q;
  always_ff @(posedge clk) q <= '{v: 1'b1, m: a};
  assign o = q.m;
endmodule
module top (input logic clk, input logic [3:0] a, output logic [3:0] o1, output logic [3:0] o2);
  sub u1(.clk(clk), .a(a), .o(o1));
  sub u2(.clk(clk), .a(a), .o(o2));
endmodule
