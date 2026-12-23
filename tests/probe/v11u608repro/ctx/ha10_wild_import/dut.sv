package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
endpackage
module top;
  import p::*;
  a_t [1:0] x;
  assign x = 16'h1234;
endmodule
