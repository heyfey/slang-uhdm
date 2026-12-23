// § unitPortDimBind580 — RESIDUE: the binding is golden's (or none); another object differs
parameter int N = 2;
module top(a, b);
  input logic a [N];
  output logic b;
  parameter int N = 3;
  assign b = a[0];
endmodule
