package pk; typedef logic [3:0] T; endpackage
interface ifc; import pk::*; T din [2]; modport m(input din); endinterface
module leaf(ifc.m p, output logic [3:0] y);
  assign y = p.din[0];
endmodule
module top(output logic [3:0] y [2]);
  for (genvar g = 0; g < 2; g++) begin : gb
    ifc i();
    leaf d(.p(i.m), .y(y[g]));
  end
endmodule
