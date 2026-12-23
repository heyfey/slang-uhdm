module dut (output int o);
  struct { shortint a; byte b; int c; } s = '{1, 2, 3};
  assign o = s.c;
endmodule
