module top;
  typedef union tagged { int i; void n; } u;
  typedef struct { u f; int g; } s_t;
  s_t s;
endmodule
