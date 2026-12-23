// § unitPortDimBind580 — control outside the law
parameter int N = 2;
package p; parameter int N = 3; endpackage
module top import p::*; (input logic a [N], output logic b);
  assign b = a[0];
endmodule
