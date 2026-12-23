module dut #(parameter [3:0] A = 3) (output logic [127:0] w);
  assign w = {A == 3 ? A : 4'd0, 1'b0};
endmodule
