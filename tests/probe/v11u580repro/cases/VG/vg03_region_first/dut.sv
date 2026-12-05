// § genIfUnitParamBindTop580 — region item or nested if: the $unit condition stays unbound (held-out cell)
parameter int K = 2;
module top(input logic x, output logic y);
  generate
    if (K > 1) begin : a
      assign y = x;
    end else begin : b
      assign y = ~x;
    end
  endgenerate
endmodule
