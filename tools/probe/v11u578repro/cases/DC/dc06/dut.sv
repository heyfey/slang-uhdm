module dut(output logic [64:0] c);
  assign c = {{2{1}}, 1'b0};
endmodule
