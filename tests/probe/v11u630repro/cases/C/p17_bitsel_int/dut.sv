module dut #(parameter int A = 3) (output logic [127:0] w);
  assign w = {A[1], 1'b0};
endmodule
