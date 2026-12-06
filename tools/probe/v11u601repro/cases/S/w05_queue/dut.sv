module dut(output int y);
  typedef struct { int a; int q[$]; int c; } t;
  t s = '{1, '{}, 3};
  assign y = s.a;
endmodule
