module dut(output int y);
  class C; endclass
  typedef struct { int a; C h; int c; } t;
  t s = '{1, null, 3};
  assign y = s.a;
endmodule
