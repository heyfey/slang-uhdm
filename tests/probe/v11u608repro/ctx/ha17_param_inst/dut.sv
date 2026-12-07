module sub #(parameter int N = 2);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  a_t [N-1:0] x;
  assign x = '0;
endmodule
module top; sub #(2) u(); sub #(3) v(); endmodule
