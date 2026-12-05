// § unitPortDimBind580 — port or subroutine-argument $unit dimension ref binds the design parameter (held-out cell)
parameter int N = 2;
module top(input logic x, output logic b [N]);
  assign b[0] = x;
  assign b[1] = x;
endmodule
