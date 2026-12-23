module dut(output logic [63:0] c [2]);
  assign c[0] = {1, 2};
  assign c[1] = 64'd0;
endmodule
