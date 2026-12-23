module dut(output logic [32:0] c);
  assign c = {$clog2(8), 1'b0};
endmodule
