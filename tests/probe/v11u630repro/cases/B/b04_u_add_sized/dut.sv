module dut #(parameter A = 4'd2 + 4'd3) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
