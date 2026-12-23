module dut #(parameter logic [31:0] A = 'hF) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
