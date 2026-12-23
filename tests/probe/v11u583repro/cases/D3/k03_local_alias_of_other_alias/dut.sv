package s;
  typedef struct packed { int a; int b; } cfg_t;
endpackage
package q;
  typedef s::cfg_t alias_t;
endpackage
package p;
  typedef q::alias_t a2_t;
  localparam a2_t D = '{a: 1, b: 2};
  localparam s::cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
