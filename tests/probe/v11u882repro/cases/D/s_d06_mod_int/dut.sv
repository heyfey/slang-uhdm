module dut_top #(parameter P = 2) (input b, output o);
  int rv = 3;
  if (1) begin : g
    sz u1 (.d(rv), .q(o));
  end
endmodule
