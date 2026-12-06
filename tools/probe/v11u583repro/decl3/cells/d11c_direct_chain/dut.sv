package p;
  typedef struct packed { int a; int b; } cfg_t;
  localparam cfg_t D = '{a: 1, b: 2};
  localparam cfg_t D2 = D;
  localparam cfg_t C = '{a: D2.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
