module dut #(parameter [7:0] A = 3) (output logic [127:0] w);
  assign w = {A[3:0], 1'b0};
endmodule
