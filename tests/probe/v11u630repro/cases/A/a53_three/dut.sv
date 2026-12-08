module dut #(parameter [3:0] A = 1) (output logic [127:0] w);
  assign w = {1'b1, A, 2'b01};
endmodule
