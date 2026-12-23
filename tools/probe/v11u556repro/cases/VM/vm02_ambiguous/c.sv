module top(output int o);
  typedef struct packed { logic [31:0] label; } s_t;
  s_t s;
  m1 u1(.q()); m2 u2(.q());
  assign s.label = 1;
  assign o = s.label;
endmodule
