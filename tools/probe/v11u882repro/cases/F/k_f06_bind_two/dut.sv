module dut_top (input b, output o);
  mid m1 ();
  mid m2 ();
endmodule
module mid;
  int rv = 3;
endmodule
module sz(input [7:0] d, output q);
endmodule
bind mid sz u1 (.d(rv), .q());
