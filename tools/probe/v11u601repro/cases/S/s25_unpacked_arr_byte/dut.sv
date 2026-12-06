module dut(output int y);
  typedef struct { byte a[3]; int b; } t;
  t s = '{'{1, 2, 3}, 4};
  assign y = s.b;
endmodule
