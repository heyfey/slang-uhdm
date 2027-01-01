module top (output logic [3:0] y);
  for (genvar g = 0; g < 2; g++) begin : row
    logic [3:0] v;
  end
  for (genvar k = 0; k < 1; k++) begin : gg
    assign row[k].v = 4'h1;
  end
  assign y = 4'h0;
endmodule
