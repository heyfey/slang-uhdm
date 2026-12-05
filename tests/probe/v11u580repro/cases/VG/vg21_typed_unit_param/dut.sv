// § genIfUnitParamBindTop580 — module-level if-generate: its $unit condition binds (held-out cell)
typedef logic [3:0] n_t;
parameter n_t K = 4'd2;
module top(input logic x, output logic y);
  if (K > 1) begin : a
    assign y = x;
  end else begin : b
    assign y = ~x;
  end
endmodule
