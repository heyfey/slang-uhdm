package p;
  typedef struct packed { int a; int b; } s_t;
  localparam s_t D = '{a: $clog2(8), b: 1 ? 4 : 5};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
