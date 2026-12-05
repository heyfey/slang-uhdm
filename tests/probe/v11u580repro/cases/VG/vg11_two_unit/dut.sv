// § genIfUnitParamBindTop580 — module-level if-generate: its $unit condition binds (held-out cell)
parameter int K = 2;
parameter int L = 3;
module top(input logic x, output logic y);
  if (K < L) begin : a
    assign y = x;
  end else begin : b
    assign y = ~x;
  end
endmodule
