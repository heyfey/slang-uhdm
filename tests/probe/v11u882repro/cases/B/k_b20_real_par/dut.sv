module dut_top #(parameter P = 2) (input b, output o);
  localparam real R = 2.5;
  real rv = R;
  sz u1 (.d(rv), .q(o));
endmodule
module sz(input [7:0] d, output q);
endmodule
