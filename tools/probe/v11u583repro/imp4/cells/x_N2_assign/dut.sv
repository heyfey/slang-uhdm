package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { int k; cfg_t i; } outer_t;
  localparam outer_t O = '{k: 3, i: '{a: 1, b: 2}};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
module top (output int o); import p::*; assign o = C.b; endmodule
