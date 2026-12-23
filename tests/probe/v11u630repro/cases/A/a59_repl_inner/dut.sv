module dut #(parameter [3:0] A = 9) (output logic [127:0] w);
  assign w = {A, {2{1'b0}}};
endmodule
