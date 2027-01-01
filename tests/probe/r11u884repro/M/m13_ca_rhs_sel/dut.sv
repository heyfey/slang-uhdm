module mem;
  for (genvar g = 0; g < 2; g++) begin : row
    logic [3:0] v;
  end
endmodule
module top (output logic y);
  mem i_mem ();
  assign y = i_mem.row[0].v[1];
endmodule
