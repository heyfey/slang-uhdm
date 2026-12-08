module dut #(parameter [3:0] A = 4'b1101) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
