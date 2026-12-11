module dut #(parameter [1:0][1:0][3:0] P = 16'h1234) (output logic [15:0] o);
  assign o = P;
endmodule
