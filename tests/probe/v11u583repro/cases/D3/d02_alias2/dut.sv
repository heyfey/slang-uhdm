package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
  typedef alias_t alias2_t;
  localparam alias2_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
