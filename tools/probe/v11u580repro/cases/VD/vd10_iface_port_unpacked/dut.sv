// § unitPortDimBind580 — RESIDUE: the binding is golden's (or none); another object differs
parameter int N = 2;
interface ifc(input logic c [N]);
  logic s;
  assign s = c[0];
endinterface
module top(input logic a [N], output logic b);
  ifc i0(.c(a));
  assign b = i0.s;
endmodule
