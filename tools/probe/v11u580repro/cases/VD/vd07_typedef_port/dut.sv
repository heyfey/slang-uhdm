// § unitPortDimBind580 — RESIDUE: the binding is golden's (or none); another object differs
parameter int N = 2;
typedef logic arr_t [N];
module top(input arr_t a, output logic b);
  assign b = a[0];
endmodule
