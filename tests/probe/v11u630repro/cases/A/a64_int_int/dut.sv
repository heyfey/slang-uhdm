module dut #(parameter int A = 5, parameter int B = 6) (output logic [127:0] w);
  assign w = {A, B};
endmodule
