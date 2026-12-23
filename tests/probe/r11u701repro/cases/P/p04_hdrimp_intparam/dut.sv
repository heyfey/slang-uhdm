package pk;
  localparam int DEF = 4;
endpackage
interface ifc import pk::*; ();
  logic [DEF-1:0] x;
  modport m(input x);
endinterface
module leaf(ifc.m p, output logic [3:0] y);
  assign y = p.x;
endmodule
module top(output logic [3:0] y);
  ifc i();
  leaf d(.p(i.m), .y(y));
endmodule
