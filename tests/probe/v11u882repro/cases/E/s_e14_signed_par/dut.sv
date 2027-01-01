module dut_top #(parameter int signed P = 2) (input [7:0] v, output o);
  sz u1 (.d(v[P:0]), .q(o));
endmodule
