module dut_top (input [7:0] v, output o);
  mid #(.P(3)) m1 ();
  mid m2 ();
endmodule
module mid #(parameter P = 2);
  real rv = P;
  sz u1 (.d(rv), .q());
endmodule
module sz(input [7:0] d, output q);
endmodule
