package p;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  typedef struct packed { e_t a; e_t b; } s_t;
  localparam s_t D = '{a: E1, b: E2};
  localparam s_t C = '{a: D.a, b: D.b};
endpackage
module top; import p::*; int x; initial x = int'(C.a); endmodule
