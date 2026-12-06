package p;
  localparam int W = 6;
  typedef struct packed { int a; int b; } cfg_t;
  localparam cfg_t D = '{a: 2 * 3 + 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
