module dut(output logic [64:0] c);
  genvar g;
  for (g = 0; g < 1; g++) begin : b
    assign c = {g, 1'b0};
  end
endmodule
