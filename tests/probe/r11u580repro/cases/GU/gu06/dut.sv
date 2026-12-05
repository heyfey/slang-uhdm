// § genIfUnitParamBindTop580 — if and else-if without else: the head binds, the gen_if link does not
parameter int unsigned P = 4;
module top(output logic [3:0] o);
  if (P == 0) begin : a
    assign o = 0;
  end else if (P == 4) begin : b
    assign o = 1;
  end
endmodule
