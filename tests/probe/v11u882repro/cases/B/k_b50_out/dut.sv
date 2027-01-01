module dut_top #(parameter P = 2) (input b, output o);
  int rv = 3;
  sz u1 (.d(b), .q(rv));
endmodule
module sz(input d, output int q);
endmodule
