module dut #(parameter shortint A = 5) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
