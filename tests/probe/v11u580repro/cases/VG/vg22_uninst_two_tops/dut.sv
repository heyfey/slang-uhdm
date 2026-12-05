// § genIfUnitParamBindTop580 — module-level if-generate: its $unit condition binds (held-out cell)
parameter int K = 2;
module t1(input logic x, output logic y);
  if (K > 1) begin : a
    assign y = x;
  end else begin : b
    assign y = ~x;
  end
endmodule
module t2(input logic x, output logic y);
  if (K < 1) begin : a
    assign y = x;
  end
endmodule
