package p;
  typedef struct packed { int a; int b; int c; } cfg_t;
  typedef cfg_t alias_t;
  localparam alias_t D = '{a: 1, b: 2, c: 5};
  localparam cfg_t C = '{a: D.a, b: 3, c: D.c};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
