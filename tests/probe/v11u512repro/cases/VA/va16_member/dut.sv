module top();
  typedef struct packed { logic [3:0] f; logic [3:0] g; } s_t;
  s_t s;
  logic [3:0] r;
  initial r = (s.f |= 4'h1);
endmodule
