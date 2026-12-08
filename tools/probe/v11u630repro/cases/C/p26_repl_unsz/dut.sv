module dut #(parameter [3:0] A = 3) (output logic [127:0] w);
  assign w = {{2{1}}, A};
endmodule
