module dut(output logic [3:0] w [3] = '{4'h1, 4'h2, 4'h3});
  for (genvar g = 0; g < 3; g++) begin : gf
    logic [3:0] x = 'h5;
  end
endmodule
