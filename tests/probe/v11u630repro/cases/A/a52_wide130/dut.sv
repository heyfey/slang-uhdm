module dut #(parameter [3:0] A = 1) (output logic [127:0] w);
  assign w = {A, 126'h3};
endmodule
