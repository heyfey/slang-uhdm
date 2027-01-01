module dut_top #(parameter P = 2) (input b, output o);
  integer rv = 'x;
  sz u1 (.d(rv), .q(o));
endmodule
module sz(input [7:0] d, output q);
endmodule
