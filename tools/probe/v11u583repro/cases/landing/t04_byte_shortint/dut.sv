package p;
  typedef struct packed { byte a; shortint b; } s_t;
  localparam s_t D = '{a: 8'd5, b: 16'd300};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
