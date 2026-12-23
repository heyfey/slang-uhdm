module dut(output logic [64:0] c);
  assign c = {{1, 2}, 1'b0};
endmodule
