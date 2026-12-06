module dut(output int y);
  typedef struct { int a; event e; int c; } t;
  t s = '{1, null, 3};
  assign y = s.a;
endmodule
