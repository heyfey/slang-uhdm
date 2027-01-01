module leaf;
  for (genvar g = 0; g < 2; g++) begin : row
    logic [3:0] v;
  end
endmodule
module mid;
  leaf l ();
endmodule
module top (output logic [3:0] y);
  mid m ();
  assign m.l.row[1].v = 4'h1;
  assign y = 4'h0;
endmodule
