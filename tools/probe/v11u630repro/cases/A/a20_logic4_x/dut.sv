module dut #(parameter logic [3:0] A = 4'b1x0z) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
