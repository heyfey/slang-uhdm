module dut (output int o);
  typedef struct { int a; longint b; } t;
  t s = '{1, '1};
  assign o = s.a;
endmodule
