module child(output reg [3:0] o = 'h5);
endmodule
module dut(output logic [3:0] w [3], output reg [3:0] t = 'h7);
  for (genvar g = 0; g < 3; g++) begin : gf
    child u(.o(w[g]));
  end
endmodule
