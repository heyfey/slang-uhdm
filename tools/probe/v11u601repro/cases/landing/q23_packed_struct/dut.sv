module dut (output int o);
  struct packed { int a; int b; } s = '{1, 2};
  assign o = s.b;
endmodule
