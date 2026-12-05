// § unitPortDimBind580 — port or subroutine-argument $unit dimension ref binds the design parameter (held-out cell)
parameter int N = 2;
module top #(parameter int N = 3)(input logic a [N], output logic b);
  assign b = a[0];
endmodule
