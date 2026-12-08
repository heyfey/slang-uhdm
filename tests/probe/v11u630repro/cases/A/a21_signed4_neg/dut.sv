module dut #(parameter logic signed [3:0] A = -1) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
