module dut #(parameter [1:0][7:0] P = 'h1234) (output logic [7:0] o);
  assign o = P[1];
endmodule
