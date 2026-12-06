package p;
  typedef struct packed { bit a; bit b; } s_t;
  localparam s_t D = '{a: 1'b1, b: 1'b0};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
