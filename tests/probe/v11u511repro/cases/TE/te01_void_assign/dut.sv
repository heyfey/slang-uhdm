module top;
  typedef union tagged { int i; void n; } u;
  u x;
  initial x = tagged n;
endmodule
