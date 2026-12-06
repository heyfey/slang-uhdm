package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef struct packed { int a; int b; } oth_t;
  localparam oth_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
