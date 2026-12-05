// § genIfUnitParamBindTop580 — module-level if-generate: its $unit condition binds (held-out cell)
parameter int K = 2;
module top(input logic x, output logic y);
  if (K == 2)
    assign y = x;
  else
    assign y = ~x;
endmodule
