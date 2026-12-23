package pk;
  typedef enum logic [1:0] {A, B, C} e_t;
endpackage
module top import pk::*; (input logic clk, input e_t a, output e_t o);
  typedef struct packed {
    logic  v;
    e_t m;
  } s_t;
  s_t q;
  always_ff @(posedge clk) q <= '{v: 1'b1, m: a};
  assign o = q.m;
endmodule
