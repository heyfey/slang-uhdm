// § genIfUnitParamBindTop580 — three-link chain without else: only the head binds
parameter int unsigned P = 4;
module top(output logic [3:0] o);
  if (P == 0) begin : a
    assign o = 0;
  end else if (P == 1) begin : b
    assign o = 1;
  end else if (P == 2) begin : c
    assign o = 1;
  end
endmodule
