module dut #(parameter [3:0] A = 3) (output logic [127:0] w);
  assign w = {(A + 4'd1) == 4'd4, 1'b0};
endmodule
