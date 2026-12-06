module dut(output int y);
  typedef struct { int a; int b; int c; } t;
  t s = '{3{1}};
  assign y = s.b;
endmodule
