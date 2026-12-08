module dut #(parameter int B = 3, parameter A = B) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
