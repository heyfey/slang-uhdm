module dut #(parameter type T = logic [3:0], parameter T A = 3) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
