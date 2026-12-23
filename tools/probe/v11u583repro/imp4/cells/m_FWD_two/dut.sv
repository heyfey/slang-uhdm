package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct flat_t;
  typedef flat_t alias_t;
  typedef struct packed { int i; int j; int k; } flat_t;
  localparam alias_t O = '{i: 1, j: 2, k: 3};
  localparam cfg_t C = '{a: 5, b: O.k};
endpackage
module s1 (output int o); import p::*; assign o = C.b; endmodule
module s2 (output int o); import p::*; assign o = C.a; endmodule
module top (output int o1, o2); s1 u1(.o(o1)); s2 u2(.o(o2)); endmodule
