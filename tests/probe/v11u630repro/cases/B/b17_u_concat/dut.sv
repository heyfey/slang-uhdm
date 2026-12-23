module dut #(parameter A = {4'd1, 4'd2}) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
