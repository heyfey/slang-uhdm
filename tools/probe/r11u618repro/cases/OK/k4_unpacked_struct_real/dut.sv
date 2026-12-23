module top(output int o);
  typedef struct { int a; real b; } s_t;
  parameter s_t p = '{a: 1, b: 1.0/0.0};
  assign o = p.a;
endmodule
