module dut(output int y);
  typedef struct { int a = 5; int b; } t;
  t s = '{1, 2};
  assign y = s.b;
endmodule
