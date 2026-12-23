package p;
  typedef struct packed { logic [3:0] a; logic [5:0] b; } s_t;
  localparam s_t D = '{a: 4'b1010, b: 6'o17};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
