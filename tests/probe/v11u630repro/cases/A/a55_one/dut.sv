module dut #(parameter [3:0] A = 9) (output logic [127:0] w);
  assign w = {A};
endmodule
