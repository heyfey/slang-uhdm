package p;
  typedef struct packed { int a; int b; } cfg_t;
  parameter cfg_t D = '{a: 1, b: 2};
  parameter cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
