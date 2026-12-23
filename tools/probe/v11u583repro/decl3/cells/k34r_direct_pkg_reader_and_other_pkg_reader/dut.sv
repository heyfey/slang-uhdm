package p;
  typedef struct packed { int a; int b; } cfg_t;
  localparam cfg_t D = '{a: 1, b: 2};
  localparam cfg_t C = '{a: D.a, b: 3};
endpackage
package r;
  localparam p::cfg_t E = '{a: p::D.a, b: 4};
endpackage
module top (output int o);
  assign o = p::C.b + r::E.b;
endmodule
