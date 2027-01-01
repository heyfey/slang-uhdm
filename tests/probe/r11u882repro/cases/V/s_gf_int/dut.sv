module dut_top #(parameter P = 2) (input b, output o);
  int rv = 3;
  for (genvar i = 0; i < 3; i++) begin : g
    sz u1 (.d(rv), .q(o));
  end
endmodule
