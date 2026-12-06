package p;
  typedef struct packed { int a; int b; } in_t;
  typedef struct packed { in_t h; int c; } cfg_t;
  localparam in_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{h: '{a: D.a, b: 5}, c: 3};
endpackage
module top (output int o);
  assign o = p::C.c;
endmodule
