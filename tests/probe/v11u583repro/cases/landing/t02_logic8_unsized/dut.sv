package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t D = '{a: 255, b: 1};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
