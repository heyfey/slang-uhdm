package p;
  typedef struct packed { int a; int b; } cfg_t;
  localparam int ARR [2] = '{5, 6};
  localparam cfg_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: ARR[1]};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
