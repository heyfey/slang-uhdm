package pk; typedef logic [3:0] mubi_t; endpackage
interface ifc; logic [3:0] o; modport mp(output o); endinterface
module sub import pk::*; (ifc.mp p, input mubi_t a);
  assign p.o = a;
endmodule
module top(input logic [3:0] a); ifc i0(); if (0) begin : g sub u(.p(i0), .a(a)); end endmodule
