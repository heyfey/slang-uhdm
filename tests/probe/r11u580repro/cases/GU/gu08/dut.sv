// § genIfUnitParamBindTop580 — if-else nested in a generate block: does not bind
parameter int unsigned P = 4;
module top(output logic [3:0] o);
  if (1) begin : g
    if (P == 0) begin : a
      assign o = 0;
    end else begin : b
      assign o = 1;
    end
  end
endmodule
