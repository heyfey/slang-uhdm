module top;
  typedef union tagged { int i; void n; } u;
  u x; int k;
  initial x = tagged i (k + 1);
endmodule
