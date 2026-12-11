module dut #(parameter [1:0][1:0][3:0] P = 16'h1234) (output logic [7:0] o);
  assign o = P[1];
endmodule
