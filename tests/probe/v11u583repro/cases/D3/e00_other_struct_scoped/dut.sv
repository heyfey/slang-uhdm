package s;
  typedef struct packed { int a; int b; } cfg_t;
endpackage
package p;
  localparam s::cfg_t D = '{a: 1, b: 2};
  localparam s::cfg_t C = '{a: D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
