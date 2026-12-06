package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
  localparam cfg_t B0 = '{a: 1, b: 2};
  localparam alias_t D = B0;
  localparam cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
