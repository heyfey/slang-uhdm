module dut #(parameter [3:0] A = 5) (output logic [127:0] w);
  assign w = {A - 1};
endmodule
