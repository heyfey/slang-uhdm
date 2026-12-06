module dut(output int y);
  typedef struct { int x; int y; } in_t;
  typedef struct { in_t i; int b; } t;
  t s = '{'{1, 2}, 3};
  assign y = s.b;
endmodule
