module dut_top #(parameter P = 2, Q = 3, parameter [3:0] H = 4'h5) (input [7:0] v, input b, output o);
  localparam L = P + 1;
  sz u1 (.d(b ? {8{1'b1}} : v), .q(o));
endmodule
