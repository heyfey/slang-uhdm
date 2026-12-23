module dut(output int y);
  typedef struct { int a; int h; int c; } t;
  t s = '{1, 0, 3};
  assign y = s.a;
endmodule
