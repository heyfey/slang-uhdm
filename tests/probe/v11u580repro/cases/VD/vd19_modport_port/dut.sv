// § unitPortDimBind580 — control outside the law
parameter int N = 2;
interface ifc; logic s [N]; modport m(input s); endinterface
module leaf(ifc.m p, output logic b);
  assign b = p.s[0];
endmodule
module top(output logic b);
  ifc i0();
  assign i0.s[0] = 1'b1;
  assign i0.s[1] = 1'b0;
  leaf u(.p(i0), .b(b));
endmodule
