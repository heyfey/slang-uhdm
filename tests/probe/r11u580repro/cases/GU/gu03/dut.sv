// § genIfUnitParamBindTop580 — top-level if without else: binds
parameter int unsigned P = 4;
module top(output logic [3:0] o);
  if (P == 0) begin : a
    assign o = 0;
  end
endmodule
