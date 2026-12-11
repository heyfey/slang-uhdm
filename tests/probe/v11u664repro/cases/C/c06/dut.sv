module child(output logic [3:0] o = 4'h5);
endmodule
module dut(output logic [3:0] w [3]);
  for (genvar g = 0; g < 3; g++) begin : gf
    child u(.o(w[g]));
  end
endmodule
