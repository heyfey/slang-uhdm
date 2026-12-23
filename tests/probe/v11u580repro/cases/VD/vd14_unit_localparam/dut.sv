// § unitPortDimBind580 — port or subroutine-argument $unit dimension ref binds the design parameter (held-out cell)
localparam int N = 2;
module top(input logic a [N], output logic b);
  assign b = a[0];
endmodule
