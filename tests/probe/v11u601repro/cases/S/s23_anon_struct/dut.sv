module dut(output int y);
  struct { int a; byte b; } s = '{1, 2};
  assign y = s.a;
endmodule
