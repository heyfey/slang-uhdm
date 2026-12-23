module dut(output int y);
  typedef struct packed { logic [3:0] p; logic [3:0] q; } p_t;
  typedef struct { p_t pm; int b; } t;
  t s = '{1, 2};
  assign y = s.b;
endmodule
