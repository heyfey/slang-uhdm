module dut (output logic o);
  reg [7:0] m [4];
  for (genvar g = 0; g < 3; g++) begin : gl
    initial foreach (m[i]) m[i] = 8'(g);
  end
  assign o = 1'b0;
endmodule
