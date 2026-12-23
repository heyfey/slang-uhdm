package p;
  typedef struct packed { logic signed [7:0] a; int b; } s_t;
  localparam s_t D = '{a: -8'sd1, b: 4};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
