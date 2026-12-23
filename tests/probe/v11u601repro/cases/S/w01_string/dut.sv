module dut(output int y);
  typedef struct { int a; string n; } t;
  t s = '{1, "x"};
  assign y = s.a;
endmodule
