module top();
  typedef struct { int a [3]; int b; } s_t;
  s_t s;
  initial s = '{a: '{1: 4, default: 0}, b: 1};
endmodule
