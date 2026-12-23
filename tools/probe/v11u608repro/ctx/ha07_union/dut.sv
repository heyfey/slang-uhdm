module top;
  typedef union packed { logic [7:0] a; logic [7:0] b; } u_t;
  typedef u_t a_t;
  a_t [1:0] x;
  assign x = 16'h1234;
endmodule
