module dut #(parameter [3:0] A = 9) (output logic [127:0] w);
  assign w = {1'b1, 1'b0, A};
endmodule
