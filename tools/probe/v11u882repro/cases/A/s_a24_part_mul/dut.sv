module dut_top #(parameter P = 2, Q = 3) (input [7:0] v, input [7:0] v2, input b, output o);
  sz u1 (.d(v[P*2-1:P]), .q(o));
endmodule
