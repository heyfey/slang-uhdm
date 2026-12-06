package p;
  typedef struct packed { int x; int y; } in_t;
  typedef struct packed { in_t h; int a; int b; } cfg_t;
  typedef cfg_t alias_t;
  localparam alias_t D = '{h: '{x: 5, y: 6}, a: 1, b: 2};
  localparam cfg_t C = '{h: '{x: 7, y: 8}, a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
