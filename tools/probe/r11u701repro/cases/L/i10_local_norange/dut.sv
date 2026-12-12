interface ifc; typedef logic T; T din [2]; modport m(input din); endinterface
module leaf(ifc.m p, output logic y);
  assign y = p.din[0];
endmodule
module top(output logic y);
  ifc i();
  leaf d(.p(i.m), .y(y));
endmodule
