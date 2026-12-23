package p;
  typedef struct packed { int a; int b; } s_t;
  typedef struct packed { logic [7:0] p; logic [15:0] q; } r_t;
  localparam s_t D = '{a: 1, b: 2};
  localparam r_t C2 = '{p: D.a, q: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C2.p); endmodule
