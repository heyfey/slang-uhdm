// § unitPortDimBind580 — control outside the law
parameter int N = 2;
module top(input logic x, output logic b);
  logic arr [N];
  assign arr[0] = x;
  assign arr[1] = x;
  assign b = arr[1];
endmodule
