package p;
  typedef struct packed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
  localparam alias_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
  localparam alias_t E = '{a: D.b, b: D.a};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
