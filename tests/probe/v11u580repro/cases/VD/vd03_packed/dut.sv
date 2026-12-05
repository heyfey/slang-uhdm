// § unitPortDimBind580 — control outside the law
parameter int N = 4;
module top(input logic [N-1:0] a, output logic b);
  assign b = a[0];
endmodule
