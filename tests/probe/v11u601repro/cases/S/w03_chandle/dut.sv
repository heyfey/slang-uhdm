module dut(output int y);
  typedef struct { int a; chandle h; int c; } t;
  t s = '{1, null, 3};
  assign y = s.a;
endmodule
