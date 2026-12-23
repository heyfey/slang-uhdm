module top(output logic [15:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  typedef union packed { a_t [1:0] m; logic [15:0] r; } w_t;
  w_t x;
  assign x = 16'h1234;
  assign o = x;
endmodule
