module dut #(parameter bit A = 1) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
