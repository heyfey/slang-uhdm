module dut_top #(parameter P = 2) (input b, output o);
  int rv = 3;
  sz u1 (.d(rv), .q(o));
endmodule
module sz(input int d, output q);
endmodule
