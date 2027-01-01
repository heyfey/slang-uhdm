module dut_top #(parameter P = 2) (input b, output o);
  sz u1 (.d(rv), .q(o));
  int rv = 3;
endmodule
