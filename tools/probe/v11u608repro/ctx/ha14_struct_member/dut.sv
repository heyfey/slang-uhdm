module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  typedef struct packed { a_t [1:0] m; } o_t;
  o_t x;
  assign x = 16'h1234;
endmodule
