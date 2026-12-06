package p;
  typedef struct packed { longint a; longint b; } s_t;
  localparam s_t D = '{a: 64'd5, b: 5000000000};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
