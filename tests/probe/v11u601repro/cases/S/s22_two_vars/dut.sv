module dut(output int y);
  typedef struct { int a; int b; int c; } t;
  t s = '{1, 2, 3}, u = '{4, 5, 6};
  assign y = s.b + u.b;
endmodule
