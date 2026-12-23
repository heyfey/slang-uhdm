module dut(output logic [63:0] c);
  assign c = {1, 2} | 64'd0;
endmodule
