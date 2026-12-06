package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { cfg_t i; int k; } outer_t;
  localparam outer_t O = '{i: '{a: 1, b: 2}, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
module sub (output int o); import p::*;
  if (1) begin : g localparam cfg_t L = C; assign o = L.a; end
endmodule
module top (output int o1, o2); sub u1(.o(o1)); sub u2(.o(o2)); endmodule
