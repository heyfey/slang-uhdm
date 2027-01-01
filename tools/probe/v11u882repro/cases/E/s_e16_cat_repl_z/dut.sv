module dut_top #(parameter P = 2, Q = 3) (input [7:0] v, input [7:0] v2, input b, output o);
  sz u1 (.d({v[3:0], {4{1'bz}}}), .q(o));
endmodule
