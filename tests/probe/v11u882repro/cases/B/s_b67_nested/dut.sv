module dut_top #(parameter P = 2) (input b, output o);
  mid m ();
endmodule
module mid;
  int rv = 3;
  sz u1 (.d(rv), .q());
endmodule
