// § unitPortDimBind580 — GAP (A): golden binds a $unit dimension ref here, the law does not
parameter int N = 2;
module top(input logic a [N*2], output logic b);
  assign b = a[0];
endmodule
