module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  typedef a_t b_t;
  typedef b_t c_t;
  c_t [1:0] x;
  assign x = 16'h1234;
endmodule
