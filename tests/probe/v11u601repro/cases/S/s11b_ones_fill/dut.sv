module dut(output int y);
  typedef struct { int a; int b; int c; } t;
  t s = '{1, '1, 3};
  assign y = s.b;
endmodule
