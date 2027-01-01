module dut_top #(parameter P = 2) (input b, output o);
  int rv = P + 1;
  sz u1 (.d(rv), .q(o));
endmodule
