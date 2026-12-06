module dut(output int y);
  typedef struct { int a; int b; } t;
  t s [2] = '{'{1, 2}, '{3, 4}};
  assign y = s[0].b;
endmodule
