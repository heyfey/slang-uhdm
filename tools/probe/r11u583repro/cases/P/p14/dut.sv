package p;
  typedef struct packed { int a; int b; } cfg_t;
  localparam cfg_t D = '{a: 1, b: 2};
  localparam int A [2] = '{D.a, D.b};
endpackage
module top (output int o);
  assign o = p::A[1];
endmodule
