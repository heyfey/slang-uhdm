module dut #(parameter [15:0] P = 16'h1234) (output logic [7:0] o);
  assign o = P[15:8];
endmodule
