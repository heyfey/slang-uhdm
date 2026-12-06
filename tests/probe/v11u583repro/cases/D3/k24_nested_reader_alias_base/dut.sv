package p;
  typedef struct packed { int x; int y; } in_t;
  typedef struct packed { in_t h; int b; } out_t;
  typedef struct packed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
  localparam alias_t D = '{a: 1, b: 2};
  localparam out_t C = '{h: '{x: D.a, y: 9}, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
