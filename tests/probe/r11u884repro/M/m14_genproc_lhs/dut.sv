module mem;
  for (genvar g = 0; g < 2; g++) begin : row
    logic [3:0] v;
  end
endmodule
module top (output logic [3:0] y);
  mem i_mem ();
  for (genvar k = 0; k < 1; k++) begin : gg
    initial i_mem.row[0].v = 4'h1;
  end
  assign y = 4'h0;
endmodule
