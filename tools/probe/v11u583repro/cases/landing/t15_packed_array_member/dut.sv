package p;
  typedef struct packed { logic [1:0][3:0] a; logic [3:0] b; } s_t;
  localparam s_t D = '{a: 8'h21, b: 4'h3};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
