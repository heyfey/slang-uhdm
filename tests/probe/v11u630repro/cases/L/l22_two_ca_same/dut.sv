module dut #(parameter [3:0] A = 3) (output logic [127:0] w, output logic [127:0] v);
  assign w = {A, 1'b0};
  assign v = {A, 1'b0};
endmodule
