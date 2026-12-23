// § unitPortDimBind580 — RESIDUE: the binding is golden's (or none); another object differs
parameter int N = 2;
interface ifc(input logic c [N]);
endinterface
module top(input logic a [N]);
  ifc i0(.c(a));
endmodule
