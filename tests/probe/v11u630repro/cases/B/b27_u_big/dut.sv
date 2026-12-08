module dut #(parameter A = 5000000000) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
