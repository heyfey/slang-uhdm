module dut #(parameter int A = 32'hFFFF_FFFF) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
