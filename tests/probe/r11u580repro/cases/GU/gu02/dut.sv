// § genIfUnitParamBindTop580 — if, else-if, else: the head binds, the link does not
parameter int unsigned P = 4;
module top(output logic [3:0] o);
  if (P == 0) begin : a
    assign o = 0;
  end else if (P == 4) begin : b
    assign o = 1;
  end else begin : c
    assign o = 2;
  end
endmodule
