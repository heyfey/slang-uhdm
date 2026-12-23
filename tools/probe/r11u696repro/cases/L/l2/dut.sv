package pk; typedef logic [3:0] T; endpackage
interface ifc; import pk::*; T din; modport m(input din); endinterface
module leaf(ifc.m p, output logic [3:0] y);
  assign y = p.din;
endmodule
module top(output logic [3:0] y);
  ifc i();
  leaf d(.p(i.m), .y(y));
endmodule
