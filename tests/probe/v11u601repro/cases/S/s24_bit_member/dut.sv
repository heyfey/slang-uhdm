module dut(output int y);
  typedef struct { bit [6:0] a; bit b; } t;
  t s = '{1, 0};
  assign y = s.a;
endmodule
