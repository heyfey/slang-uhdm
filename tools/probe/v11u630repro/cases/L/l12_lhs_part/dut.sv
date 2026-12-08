module dut #(parameter [3:0] A = 3) (output logic [127:0] w);
  assign w[7:0] = {A, 1'b0};
  assign w[127:8] = '0;
endmodule
