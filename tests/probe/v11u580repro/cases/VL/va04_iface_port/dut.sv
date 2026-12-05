// § defPortLowConnRepNet580 — def-view port LowConn binds the definition's own net (held-out cell)
interface ifc; logic s; modport m(input s); endinterface
module leaf(ifc.m p, input logic a, output logic b);
  assign b = a & p.s;
endmodule
module top(input logic x, output logic y, z);
  ifc i0();
  if (1) begin : g
    leaf u(.p(i0), .a(x), .b(y));
  end
  leaf u2(.p(i0), .a(x), .b(z));
endmodule
