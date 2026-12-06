package s;
  typedef struct packed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
  localparam alias_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
endpackage
package p;
  import s::cfg_t;
  localparam cfg_t C = '{a: 4, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
