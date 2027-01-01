module dut_top #(parameter P = 2) (input b, output o);
  int rv = 3;
endmodule
module sz(input [7:0] d, output q);
endmodule
bind dut_top sz u1 (.d(rv), .q());
