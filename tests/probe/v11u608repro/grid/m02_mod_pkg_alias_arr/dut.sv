package types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module m;
  typedef types::s_t a_t;
  a_t [1:0] x;
  assign x = 16'h1234;
endmodule
module top;
  m u();
  m v();
endmodule
