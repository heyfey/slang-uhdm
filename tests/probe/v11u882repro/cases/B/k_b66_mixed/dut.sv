module dut_top #(parameter P = 2) (input b, output o);
  int rv = 3;
  real rr = 2.5;
  sz u1 (.d(rv), .q(o));
  sz u2 (.d(rr), .q());
endmodule
module sz(input [7:0] d, output q);
endmodule
