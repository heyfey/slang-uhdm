module dut(output int y);
  typedef struct { int a[2]; int b; } t;
  t s = '{'{1, 2}, 3};
  assign y = s.b;
endmodule
