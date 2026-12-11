module top(output int o);
  typedef struct { time t; int x; } s_t;
  s_t s;
  assign o = $bits(s.t);
endmodule
