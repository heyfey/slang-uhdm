module dut(output int y);
  typedef struct { logic l; int b; } t;
  t s = '{1, 2};
  assign y = s.b;
endmodule
