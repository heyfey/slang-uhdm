int rv = 3;
module dut_top #(parameter P = 2) (input b, output o);
  sz u1 (.d($unit::rv), .q(o));
endmodule
module sz(input [7:0] d, output q);
endmodule
