package p;
  typedef struct packed { int a; int b; } cfg_t;
  localparam cfg_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
  localparam cfg_t E = '{a: D.b, b: 4};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
