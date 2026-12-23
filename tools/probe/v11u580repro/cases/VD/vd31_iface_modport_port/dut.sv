// § unitPortDimBind580 — RESIDUE: the binding is golden's (or none); another object differs
parameter int N = 2;
interface ifc(input logic c [N]);
  logic s;
  modport m(input s);
endinterface
module leaf(ifc.m p, input logic d [N], output logic b);
  assign b = p.s & d[0];
endmodule
module top(input logic a [N], output logic b);
  ifc i0(.c(a));
  leaf u(.p(i0), .d(a), .b(b));
endmodule
