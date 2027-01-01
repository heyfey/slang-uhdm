package pk;
  real rv = 1.5;
endpackage
module dut_top #(parameter P = 2) (input b, output o);
  sz u1 (.d(pk::rv), .q(o));
endmodule
