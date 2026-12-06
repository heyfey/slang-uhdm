package p;
  typedef struct packed signed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
  localparam alias_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: 4, b: D.b};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
