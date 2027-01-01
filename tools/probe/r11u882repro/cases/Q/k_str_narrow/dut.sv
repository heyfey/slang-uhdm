module dut_top #(parameter S = "TRUE") (input b, output o);
  localparam [40:1] SR = S;
  sz u1 (.d(SR), .q(o));
endmodule
module sz(input [152:1] d, output q);
endmodule
