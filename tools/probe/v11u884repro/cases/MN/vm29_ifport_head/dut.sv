interface ifc;
  for (genvar g = 0; g < 2; g++) begin : row
    logic [3:0] v;
  end
endinterface
module user (ifc p);
  assign p.row[0].v = 4'h1;
endmodule
module top (output logic [3:0] y);
  ifc i ();
  user u (i);
  assign y = 4'h0;
endmodule
