module dut #(parameter logic [15:0] P = 16'h1234) (output logic [3:0][7:0] w);
  assign w = '{P[7:0], {4'd1, 4'd2}, P[15:8], 8'd3};
endmodule
