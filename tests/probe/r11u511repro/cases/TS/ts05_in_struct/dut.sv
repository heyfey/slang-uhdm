// § unionTaggedTs511
module top();
  typedef union tagged packed { logic [3:0] a; logic [3:0] b; } u_t;
  typedef struct packed { u_t f; logic g; } s_t;
  s_t s;
  initial s.g = 1'b0;
endmodule
