package p;
  typedef struct packed { int a; logic [7:0] m; byte b; } s_t;
  localparam s_t D = '{a: -1, m: 8'hx, b: 8'd7};
  localparam s_t C = '{a: D.a, m: D.m, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
