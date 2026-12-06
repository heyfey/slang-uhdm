module dut(output int y);
  typedef struct { logic [2:0] a; int b; byte c; } t;
  t s = '{1, 2, 3};
  assign y = s.b;
endmodule
