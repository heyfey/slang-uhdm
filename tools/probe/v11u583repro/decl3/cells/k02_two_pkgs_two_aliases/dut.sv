package s;
  typedef struct packed { int a; int b; } cfg_t;
  typedef cfg_t alias_t;
  localparam alias_t E = '{a: 6, b: 7};
endpackage
package p;
  typedef s::cfg_t alias_t;
  localparam alias_t D = '{a: 1, b: 2};
  localparam s::cfg_t C = '{a: D.a, b: s::E.b};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
