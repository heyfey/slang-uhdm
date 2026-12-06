package p;
  typedef struct packed { int a; int b; } s_t;
  localparam int N = 6;
  localparam s_t D = '{a: N, b: N + 1};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
