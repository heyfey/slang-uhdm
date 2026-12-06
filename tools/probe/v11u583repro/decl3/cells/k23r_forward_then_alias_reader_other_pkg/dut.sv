package p;
  typedef cfg_t;
  typedef cfg_t alias_t;
  typedef struct packed { int a; int b; } cfg_t;
  localparam alias_t D = '{a: 1, b: 2};
endpackage
package r;
  localparam p::cfg_t C = '{a: p::D.a, b: 3};
endpackage
module top (output int o);
  assign o = r::C.b;
endmodule
