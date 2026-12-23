module dut #(parameter [3:0] A = 3) (output logic [7:0] w [2]);
  assign w[0] = {A, 1'b0};
  assign w[1] = '0;
endmodule
