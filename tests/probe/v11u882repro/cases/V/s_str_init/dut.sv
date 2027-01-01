module dut_top #(parameter P = 2) (input b, output o);
  int rv = "A";
  sz u1 (.d(rv), .q(o));
endmodule
