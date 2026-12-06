package p;
  typedef struct packed { integer a; time b; } s_t;
  localparam s_t D = '{a: 7, b: 9};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
