module dut_top #(parameter P = 2) (input b, output o);
  real rv = 1.5;
  for (genvar i = 0; i < 3; i++) begin : g
    sz u1 (.d(rv), .q(o));
  end
endmodule
module sz(input [7:0] d, output q);
endmodule
