// § genIfUnitParamBindTop580 — module-level if-generate: its $unit condition binds (held-out cell)
parameter int K = 2;
module leaf(input logic x, output logic y);
  if (K > 1) begin : a
    assign y = x;
  end else begin : b
    assign y = ~x;
  end
endmodule
module top(input logic x, output logic y, z);
  leaf u1(.x(x), .y(y));
  leaf u2(.x(x), .y(z));
endmodule
