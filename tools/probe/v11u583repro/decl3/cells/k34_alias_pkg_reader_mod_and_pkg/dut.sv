package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
  localparam alias_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  localparam p::cfg_t M = '{a: p::D.a, b: 5};
  assign o = p::C.b + M.b;
endmodule
