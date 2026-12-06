package s;
  typedef struct packed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
  localparam alias_t D = '{a: 1, b: 2};
endpackage
package p;
  import s::cfg_t;
  localparam cfg_t C = '{a: s::D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
