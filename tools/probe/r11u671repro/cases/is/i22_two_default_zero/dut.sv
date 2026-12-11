module dut #(parameter [1:0][7:0] P = '0) (output logic [15:0] o);
  assign o = P;
endmodule
