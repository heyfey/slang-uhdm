package pk; typedef logic [3:0] T; endpackage
interface ifc; import pk::*; T din [2]; endinterface
module top(output logic [3:0] y);
  ifc i();
  assign y = i.din[0];
endmodule
