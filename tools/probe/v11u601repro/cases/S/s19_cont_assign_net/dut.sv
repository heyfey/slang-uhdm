module dut(output int y);
  typedef struct { int a; int b; int c; } t;
  t s;
  assign s = '{1, 2, 3};
  assign y = s.b;
endmodule
