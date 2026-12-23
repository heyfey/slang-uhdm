package p;
  typedef struct packed { int a; int b; } s_t;
  localparam s_t D = '{a: 1 + 1, b: 2 * 3};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
