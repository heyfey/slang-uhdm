// § genIfUnitParamBindTop580 — module-level if-generate: its $unit condition binds (held-out cell)
parameter int K = 2;
module top(input logic x, output logic y);
  if (K == 1) begin : a
    assign y = x;
  end else if (K == 2) begin : b
    assign y = ~x;
  end
endmodule
