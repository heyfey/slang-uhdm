package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module m1;
  typedef p::s_t a_t;
  a_t [1:0] x;
  assign x = 16'h1;
endmodule
module m2;
  typedef p::s_t b_t;
  b_t [1:0] y;
  assign y = 16'h2;
endmodule
module top;
  m1 i1(); m2 i2(); m1 i3();
endmodule
