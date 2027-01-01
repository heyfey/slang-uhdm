module dut_top #(parameter P = 2, Q = 3, parameter [3:0] H = 4'h5) (input [7:0] v, input b, output o);
  localparam L = P + 1;
  sub s1 (.v(v), .o(o));
endmodule
module sub #(parameter R = 3) (input [7:0] v, output o);
  sz u1 (.d({R{1'b1}}), .q(o));
  sz u2 (.d(v[R:0]), .q());
endmodule
