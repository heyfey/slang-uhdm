module dut #(parameter [7:0] A = 3, parameter [3:0] B = 2) (output logic [127:0] w);
  assign w = {A + B, 1'b0};
endmodule
