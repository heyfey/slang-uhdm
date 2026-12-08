module dut #(parameter [3:0] A = 3) (output logic [127:0] w, output logic [127:0] v);
  assign w = {A, 1'b0}, v = {1'b1, A};
endmodule
