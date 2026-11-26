module dut #(parameter int P = 16) (output logic [3:0][7:0] w);
  assign w = '{8'd1, $clog2(P), 8'd2, 8'd3};
endmodule
