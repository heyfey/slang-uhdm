module dut_top #(parameter P = 2, Q = 3, parameter [3:0] H = 4'h5) (input [7:0] v, input b, output o);
  localparam L = P + 1;
  sz u1 (.d({2{1'b1}}), .q(o));
  sz u2 (.d({4{1'b0}}), .q());
endmodule
