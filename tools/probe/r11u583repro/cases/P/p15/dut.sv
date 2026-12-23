package p;
  typedef struct packed { int a; int b; } in_t;
  typedef struct packed { in_t h; int c; } cfg_t;
  localparam cfg_t D = '{h: '{a: 1, b: 2}, c: 4};
  localparam cfg_t C = '{h: '{a: D.h.a, b: 5}, c: 3};
endpackage
module top (output int o);
  assign o = p::C.c;
endmodule
