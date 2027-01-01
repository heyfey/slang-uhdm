interface ifc;
  for (genvar g = 0; g < 2; g++) begin : row
    logic [3:0] v;
  end
endinterface
module mid;
  ifc b [2] ();
endmodule
module top (output logic [3:0] y);
  mid m ();
  assign m.b[1].row[0].v = 4'h1;
  assign y = 4'h0;
endmodule
