module top(output int a, output int b, output int c);
  typedef struct { time t; int i; } s_t;
  s_t s;
  time tq;
  assign a = $bits(s.t);
  assign b = $bits(s);
  assign c = $bits(tq[7:0]);
endmodule
