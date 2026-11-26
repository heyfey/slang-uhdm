module dut #(parameter int P = 2) (output logic [3:0][7:0] w);
  always_comb w = '{P, 8'd1, 8'd2, 8'd3};
endmodule
