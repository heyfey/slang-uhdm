module dut (output int o);
  typedef struct { int a; int b; int c; } t;
  t s;
  initial s = '{1, 2, 3};
  assign o = s.b;
endmodule
