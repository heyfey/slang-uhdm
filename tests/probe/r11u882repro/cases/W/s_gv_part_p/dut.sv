module dut_top #(parameter P = 2, Q = 3, parameter [3:0] H = 4'h5) (input [7:0] v, input b, output o);
  localparam L = P + 1;
  for (genvar i = 0; i < 3; i++) begin : g
    sz u1 (.d(v[P:i]), .q(o));
  end
endmodule
