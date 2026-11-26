module dut #(parameter int signed N = -3) (output logic [3:0][7:0] w);
  assign w = '{8'd1, N, -N, N - 1};
endmodule
