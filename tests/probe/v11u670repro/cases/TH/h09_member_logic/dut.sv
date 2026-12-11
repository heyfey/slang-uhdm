module top(output int a);
  typedef struct { logic [7:0] t; int i; } s_t;
  s_t s;
  assign a = $bits(s.t);
endmodule
