module dut_top #(parameter P = 2) (input b, output o);
  longint rv = 64'hFFFF_FFFF_FFFF;
  sz u1 (.d(rv), .q(o));
endmodule
module sz(input [7:0] d, output q);
endmodule
