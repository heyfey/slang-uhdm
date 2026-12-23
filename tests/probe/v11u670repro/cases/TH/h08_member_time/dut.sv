module top(output int a);
  typedef struct { time t; int i; } s_t;
  s_t s;
  assign a = $bits(s.t);
endmodule
