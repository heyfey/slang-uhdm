module dut_top #(parameter P = 2) (input b, output o);
  if (1) begin : g
    int rv = 3;
    sz u1 (.d(rv), .q(o));
  end
endmodule
module sz(input [7:0] d, output q);
endmodule
