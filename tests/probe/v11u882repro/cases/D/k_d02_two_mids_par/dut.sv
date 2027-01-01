module dut_top (input b, output o);
  mid #(.P(4)) m1 ();
  mid m2 ();
endmodule
module mid #(parameter P = 2);
  int rv = P;
  sz u1 (.d(rv), .q());
endmodule
module sz(input [7:0] d, output q);
endmodule
