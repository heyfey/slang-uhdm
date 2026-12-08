module dut #(parameter [7:0] A = 1) (output logic [127:0] w);
  assign w = {A, "ab"};
endmodule
