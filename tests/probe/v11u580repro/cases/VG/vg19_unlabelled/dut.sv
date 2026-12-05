// § genIfUnitParamBindTop580 — module-level if-generate: its $unit condition binds (held-out cell)
parameter int K = 2;
module top(input logic x, output logic y);
  if (K > 1) begin
    assign y = x;
  end else begin
    assign y = ~x;
  end
endmodule
