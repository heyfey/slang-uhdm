package q;
  typedef struct packed { int a; int b; } cfg_t;
  localparam cfg_t D = '{a: 1, b: 2};
endpackage
package p;
  localparam q::cfg_t C = '{a: q::D.a, b: 3};
endpackage
module top (output int o);
  assign o = p::C.b;
endmodule
