// § unitPortDimBind580 — port or subroutine-argument $unit dimension ref binds the design parameter (held-out cell)
parameter int N = 2;
module leaf(input logic a [N], output logic b);
  assign b = a[1];
endmodule
module top(input logic a [N], output logic b);
  leaf u(.a(a), .b(b));
endmodule
