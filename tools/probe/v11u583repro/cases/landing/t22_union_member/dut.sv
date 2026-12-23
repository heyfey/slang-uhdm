package p;
  typedef union packed { logic [7:0] u; logic [7:0] v; } un_t;
  typedef struct packed { un_t a; logic [7:0] b; } s_t;
  localparam s_t D = '{a: 8'h11, b: 8'h22};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
