module dut #(parameter A = (3 == 3)) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
