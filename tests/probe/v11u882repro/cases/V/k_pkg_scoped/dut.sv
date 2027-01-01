package pk;
  int rv = 3;
endpackage
module dut_top #(parameter P = 2) (input b, output o);
  import pk::*;
  sz u1 (.d(pk::rv), .q(o));
endmodule
module sz(input [7:0] d, output q);
endmodule
