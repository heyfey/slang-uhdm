module dut #(parameter A = 64'h5) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
