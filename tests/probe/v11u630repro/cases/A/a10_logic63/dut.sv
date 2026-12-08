module dut #(parameter logic [62:0] A = 5) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
