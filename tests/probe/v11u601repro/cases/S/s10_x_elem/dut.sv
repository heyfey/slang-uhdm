module dut(output int y);
  typedef struct { int a; int b; int c; } t;
  t s = '{1, 'x, 3};
  assign y = s.b;
endmodule
