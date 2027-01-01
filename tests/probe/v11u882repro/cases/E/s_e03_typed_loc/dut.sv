module dut_top #(parameter P = 2, Q = 3) (input [7:0] v, input [7:0] v2, input b, output o);
  localparam [3:0] L = 3;
  sz u1 (.d(v[L:0]), .q(o));
endmodule
