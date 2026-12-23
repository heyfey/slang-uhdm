module dut #(parameter N = 2, parameter [N-1:0][7:0] P = 16'h1234) (output logic [7:0] o);
  assign o = P[1];
endmodule
