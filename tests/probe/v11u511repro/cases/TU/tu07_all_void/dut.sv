module top;
  typedef union tagged { void a; void b; void c; } u;
  u x;
  initial x = tagged b;
endmodule
