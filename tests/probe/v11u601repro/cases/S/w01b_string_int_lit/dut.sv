module dut(output int y);
  typedef struct { int a; string n; int c; } t;
  t s = '{1, "x", 3};
  assign y = s.a;
endmodule
