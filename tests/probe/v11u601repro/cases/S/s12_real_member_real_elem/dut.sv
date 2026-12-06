module dut(output int y);
  typedef struct { real r; int b; } t;
  t s = '{2.5, 2};
  assign y = s.b;
endmodule
