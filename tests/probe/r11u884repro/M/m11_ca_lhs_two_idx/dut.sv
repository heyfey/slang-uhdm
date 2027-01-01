module mem;
  for (genvar g = 0; g < 2; g++) begin : row
    for (genvar h = 0; h < 2; h++) begin : col
      logic [3:0] v;
    end
  end
endmodule
module top (output logic [3:0] y);
  mem i_mem ();
  assign i_mem.row[0].col[1].v = 4'h1;
  assign y = 4'h0;
endmodule
