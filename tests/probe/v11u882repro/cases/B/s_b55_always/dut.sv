module dut_top #(parameter P = 2) (input b, output o);
  int rv = 3;
  always @(b) rv = 5;
  sz u1 (.d(rv), .q(o));
endmodule
