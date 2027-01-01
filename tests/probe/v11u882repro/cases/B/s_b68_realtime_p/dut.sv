module dut_top #(parameter P = 2) (input b, output o);
  realtime rv = P;
  sz u1 (.d(rv), .q(o));
endmodule
