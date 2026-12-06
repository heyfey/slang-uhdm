package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam s_t D = s_t'(16'h0102);
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
