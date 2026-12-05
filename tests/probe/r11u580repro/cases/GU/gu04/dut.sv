// § genIfUnitParamBindTop580 — if-else inside a generate region: does not bind
parameter int unsigned P = 4;
module top(output logic [3:0] o);
  generate
  if (P == 0) begin : a
    assign o = 0;
  end else begin : b
    assign o = 1;
  end
  endgenerate
endmodule
